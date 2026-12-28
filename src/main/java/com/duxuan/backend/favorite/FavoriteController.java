package com.duxuan.backend.favorite;

import com.duxuan.backend.auth.security.AuthUserPrincipal;
import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.favorite.FavoriteService.FavoriteResponse;
import java.util.List;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/favorites")
public class FavoriteController {

	private final FavoriteService service;

	public FavoriteController(FavoriteService service) {
		this.service = service;
	}

	@GetMapping
	public ApiResponse<PageResponse<FavoriteResponse>> list(
			@AuthenticationPrincipal AuthUserPrincipal user,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "12") int size) {
		return ApiResponse.ok(service.list(user.getId(), page, size));
	}

	@GetMapping("/ids")
	public ApiResponse<List<Long>> ids(@AuthenticationPrincipal AuthUserPrincipal user) {
		return ApiResponse.ok(service.ids(user.getId()));
	}

	@PostMapping("/{destinationId}")
	public ApiResponse<FavoriteResponse> add(
			@AuthenticationPrincipal AuthUserPrincipal user, @PathVariable Long destinationId) {
		return ApiResponse.ok(service.add(user.getId(), destinationId));
	}

	@DeleteMapping("/{destinationId}")
	public ApiResponse<Void> remove(
			@AuthenticationPrincipal AuthUserPrincipal user, @PathVariable Long destinationId) {
		service.remove(user.getId(), destinationId);
		return ApiResponse.ok("Đã bỏ lưu địa điểm", null);
	}
}
