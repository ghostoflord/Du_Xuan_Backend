package com.duxuan.backend.itinerary;

import com.duxuan.backend.auth.security.AuthUserPrincipal;
import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.itinerary.dto.ItineraryDtos.*;
import jakarta.validation.Valid;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/itineraries")
public class ItineraryController {

	private final ItineraryService service;

	public ItineraryController(ItineraryService service) {
		this.service = service;
	}

	@GetMapping("/my")
	public ApiResponse<PageResponse<ItinerarySummary>> mine(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "12") int size) {
		return ApiResponse.ok(service.listMine(user.getId(), page, size));
	}

	@GetMapping("/{id}")
	public ApiResponse<ItineraryDetail> detail(
			@AuthenticationPrincipal AuthUserPrincipal user, @PathVariable Long id) {
		return ApiResponse.ok(service.get(user.getId(), id));
	}

	@PostMapping
	public ApiResponse<ItineraryDetail> create(
			@AuthenticationPrincipal AuthUserPrincipal user, @Valid @RequestBody ItineraryRequest request) {
		return ApiResponse.ok(service.create(user.getId(), request));
	}

	@PutMapping("/{id}")
	public ApiResponse<ItineraryDetail> update(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long id,
			@Valid @RequestBody ItineraryRequest request) {
		return ApiResponse.ok(service.update(user.getId(), id, request));
	}

	@DeleteMapping("/{id}")
	public ApiResponse<Void> delete(
			@AuthenticationPrincipal AuthUserPrincipal user, @PathVariable Long id) {
		service.delete(user.getId(), id);
		return ApiResponse.ok("Đã xóa lịch trình", null);
	}

	@PostMapping("/{id}/items")
	public ApiResponse<ItineraryDetail> addItem(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long id,
			@Valid @RequestBody ItemRequest request) {
		return ApiResponse.ok(service.addItem(user.getId(), id, request));
	}

	@PutMapping("/{id}/items/order")
	public ApiResponse<ItineraryDetail> reorder(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long id,
			@Valid @RequestBody ReorderRequest request) {
		return ApiResponse.ok(service.reorder(user.getId(), id, request));
	}

	@PutMapping("/{id}/items/{itemId}")
	public ApiResponse<ItineraryDetail> updateItem(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long id,
			@PathVariable Long itemId,
			@Valid @RequestBody ItemRequest request) {
		return ApiResponse.ok(service.updateItem(user.getId(), id, itemId, request));
	}

	@DeleteMapping("/{id}/items/{itemId}")
	public ApiResponse<ItineraryDetail> deleteItem(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@PathVariable Long id,
			@PathVariable Long itemId) {
		return ApiResponse.ok(service.deleteItem(user.getId(), id, itemId));
	}
}
