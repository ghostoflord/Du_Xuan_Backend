package com.duxuan.backend.expense;

import jakarta.validation.constraints.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

public final class ExpenseDtos {

	private ExpenseDtos() {
	}

	public record ExpenseRequest(
			@NotBlank(message = "Tên khoản chi không được để trống")
			@Size(max = 200, message = "Tên khoản chi tối đa 200 ký tự")
			String name,
			@NotBlank(message = "Nhóm chi phí không được để trống")
			@Pattern(regexp = "TRANSPORT|FOOD|TICKET|HOTEL|OTHER", message = "Nhóm chi phí không hợp lệ")
			String category,
			@NotNull(message = "Số tiền không được để trống")
			@DecimalMin(value = "0", message = "Số tiền không được âm")
			@Digits(integer = 10, fraction = 2, message = "Số tiền tối đa 10 chữ số phần nguyên và 2 chữ số thập phân")
			BigDecimal amount,
			@NotNull(message = "Ngày chi không được để trống")
			LocalDate expenseDate,
			@NotBlank(message = "Loại chi phí không được để trống")
			@Pattern(regexp = "PLANNED|ACTUAL", message = "Loại chi phí không hợp lệ")
			String expenseType,
			@Size(max = 5000, message = "Ghi chú tối đa 5000 ký tự")
			String note) {
	}

	public record ExpenseResponse(
			Long id,
			Long itineraryId,
			String name,
			String category,
			BigDecimal amount,
			LocalDate expenseDate,
			String expenseType,
			String note) {

		public static ExpenseResponse from(Expense e) {
			return new ExpenseResponse(
					e.getId(), e.getItinerary().getId(), e.getName(), e.getCategory(),
					e.getAmount(), e.getExpenseDate(), e.getExpenseType(), e.getNote());
		}
	}

	public record CategoryTotal(String category, BigDecimal planned, BigDecimal actual) {
	}

	public record ExpenseSummary(
			BigDecimal plannedTotal,
			BigDecimal actualTotal,
			BigDecimal filteredTotal,
			List<CategoryTotal> categories) {
	}
}
