package com.duxuan.backend.expense;

import com.duxuan.backend.auth.security.AuthUserPrincipal;
import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.expense.ExpenseDtos.*;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/itineraries/{itineraryId}/expenses")
public class ExpenseController {

	private final ExpenseService service;

	public ExpenseController(ExpenseService service) {
		this.service = service;
	}

	@GetMapping
	public ApiResponse<List<ExpenseResponse>> list(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long itineraryId,
			@RequestParam(required = false) String expenseType,
			@RequestParam(required = false) String category) {
		return ApiResponse.ok(service.list(user.getId(), itineraryId, expenseType, category));
	}

	@GetMapping("/summary")
	public ApiResponse<ExpenseSummary> summary(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long itineraryId,
			@RequestParam(required = false) String expenseType,
			@RequestParam(required = false) String category) {
		return ApiResponse.ok(service.summary(user.getId(), itineraryId, expenseType, category));
	}

	@GetMapping("/{expenseId}")
	public ApiResponse<ExpenseResponse> get(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long itineraryId,
			@PathVariable Long expenseId) {
		return ApiResponse.ok(service.get(user.getId(), itineraryId, expenseId));
	}

	@PostMapping
	public ApiResponse<ExpenseResponse> create(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long itineraryId,
			@Valid @RequestBody ExpenseRequest request) {
		return ApiResponse.ok(service.create(user.getId(), itineraryId, request));
	}

	@PutMapping("/{expenseId}")
	public ApiResponse<ExpenseResponse> update(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long itineraryId,
			@PathVariable Long expenseId,
			@Valid @RequestBody ExpenseRequest request) {
		return ApiResponse.ok(service.update(user.getId(), itineraryId, expenseId, request));
	}

	@DeleteMapping("/{expenseId}")
	public ApiResponse<Void> delete(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long itineraryId,
			@PathVariable Long expenseId) {
		service.delete(user.getId(), itineraryId, expenseId);
		return ApiResponse.ok("Đã xóa khoản chi", null);
	}
}
