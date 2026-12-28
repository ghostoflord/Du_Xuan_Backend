package com.duxuan.backend.expense;

import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.expense.ExpenseDtos.*;
import com.duxuan.backend.itinerary.Itinerary;
import com.duxuan.backend.itinerary.ItineraryRepository;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class ExpenseService {

	private static final List<String> CATEGORIES = List.of("TRANSPORT", "FOOD", "TICKET", "HOTEL", "OTHER");
	private static final Set<String> TYPES = Set.of("PLANNED", "ACTUAL");

	private final ExpenseRepository expenseRepository;
	private final ItineraryRepository itineraryRepository;

	public ExpenseService(ExpenseRepository expenseRepository, ItineraryRepository itineraryRepository) {
		this.expenseRepository = expenseRepository;
		this.itineraryRepository = itineraryRepository;
	}

	@Transactional(readOnly = true)
	public List<ExpenseResponse> list(Long userId, Long itineraryId, String type, String category) {
		requireOwned(userId, itineraryId);
		validateFilters(type, category);
		return expenseRepository.findFiltered(itineraryId, type, category).stream()
				.map(ExpenseResponse::from).toList();
	}

	@Transactional(readOnly = true)
	public ExpenseResponse get(Long userId, Long itineraryId, Long expenseId) {
		requireOwned(userId, itineraryId);
		return ExpenseResponse.from(requireExpense(itineraryId, expenseId));
	}

	@Transactional(readOnly = true)
	public ExpenseSummary summary(Long userId, Long itineraryId, String type, String category) {
		requireOwned(userId, itineraryId);
		validateFilters(type, category);
		Map<String, BigDecimal> sums = new HashMap<>();
		BigDecimal planned = BigDecimal.ZERO;
		BigDecimal actual = BigDecimal.ZERO;
		for (Object[] row : expenseRepository.sumByTypeAndCategory(itineraryId)) {
			String rowType = (String) row[0];
			String rowCategory = (String) row[1];
			BigDecimal amount = (BigDecimal) row[2];
			sums.put(rowType + ":" + rowCategory, amount);
			if ("PLANNED".equals(rowType)) {
				planned = planned.add(amount);
			} else if ("ACTUAL".equals(rowType)) {
				actual = actual.add(amount);
			}
		}
		List<CategoryTotal> categories = new ArrayList<>();
		for (String c : CATEGORIES) {
			categories.add(new CategoryTotal(
					c,
					sums.getOrDefault("PLANNED:" + c, BigDecimal.ZERO),
					sums.getOrDefault("ACTUAL:" + c, BigDecimal.ZERO)));
		}
		BigDecimal filtered = expenseRepository.sumFiltered(itineraryId, type, category);
		return new ExpenseSummary(planned, actual, filtered == null ? BigDecimal.ZERO : filtered, categories);
	}

	@Transactional
	public ExpenseResponse create(Long userId, Long itineraryId, ExpenseRequest request) {
		Itinerary itinerary = lockOwned(userId, itineraryId);
		Expense expense = new Expense();
		expense.setItinerary(itinerary);
		apply(expense, request);
		return ExpenseResponse.from(expenseRepository.saveAndFlush(expense));
	}

	@Transactional
	public ExpenseResponse update(Long userId, Long itineraryId, Long expenseId, ExpenseRequest request) {
		lockOwned(userId, itineraryId);
		Expense expense = requireExpense(itineraryId, expenseId);
		apply(expense, request);
		return ExpenseResponse.from(expenseRepository.saveAndFlush(expense));
	}

	@Transactional
	public void delete(Long userId, Long itineraryId, Long expenseId) {
		lockOwned(userId, itineraryId);
		expenseRepository.delete(requireExpense(itineraryId, expenseId));
	}

	private void apply(Expense expense, ExpenseRequest request) {
		int year = request.expenseDate().getYear();
		if (year < 1000 || year > 9999) {
			throw badRequest("Ngày chi không hợp lệ");
		}
		expense.setName(request.name().trim());
		expense.setCategory(request.category());
		expense.setAmount(request.amount().setScale(2));
		expense.setExpenseDate(request.expenseDate());
		expense.setExpenseType(request.expenseType());
		expense.setNote(request.note() == null || request.note().isBlank() ? null : request.note().trim());
	}

	private void validateFilters(String type, String category) {
		if (type != null && !TYPES.contains(type)) {
			throw badRequest("Loại chi phí không hợp lệ");
		}
		if (category != null && !CATEGORIES.contains(category)) {
			throw badRequest("Nhóm chi phí không hợp lệ");
		}
	}

	private void requireOwned(Long userId, Long itineraryId) {
		itineraryRepository.findByIdAndUser_Id(itineraryId, userId).orElseThrow(this::itineraryNotFound);
	}

	private Itinerary lockOwned(Long userId, Long itineraryId) {
		return itineraryRepository.findOwnedForUpdate(itineraryId, userId).orElseThrow(this::itineraryNotFound);
	}

	private Expense requireExpense(Long itineraryId, Long expenseId) {
		return expenseRepository.findByIdAndItinerary_Id(expenseId, itineraryId)
				.orElseThrow(() -> new BusinessException(
						ErrorCode.NOT_FOUND, "Không tìm thấy khoản chi", HttpStatus.NOT_FOUND));
	}

	private BusinessException itineraryNotFound() {
		return new BusinessException(ErrorCode.NOT_FOUND, "Không tìm thấy lịch trình", HttpStatus.NOT_FOUND);
	}

	private BusinessException badRequest(String message) {
		return new BusinessException(ErrorCode.BAD_REQUEST, message, HttpStatus.BAD_REQUEST);
	}
}
