package com.duxuan.backend.user;

import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.user.dto.AdminCreateUserRequest;
import com.duxuan.backend.user.dto.AdminUpdateUserRequest;
import com.duxuan.backend.user.dto.UpdateUserStatusRequest;
import com.duxuan.backend.user.dto.UserResponse;
import jakarta.validation.Valid;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/admin/users")
public class AdminUserController {

	private final AdminUserService adminUserService;

	public AdminUserController(AdminUserService adminUserService) {
		this.adminUserService = adminUserService;
	}

	@GetMapping
	public ApiResponse<PageResponse<UserResponse>> list(
			@RequestParam(required = false) String q,
			@RequestParam(required = false) UserStatus status,
			@RequestParam(required = false) String role,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "10") int size) {
		return ApiResponse.ok(adminUserService.listUsers(q, status, role, page, size));
	}

	@PostMapping
	public ApiResponse<UserResponse> create(@Valid @RequestBody AdminCreateUserRequest request) {
		return ApiResponse.ok("Tạo người dùng thành công", adminUserService.createUser(request));
	}

	@GetMapping("/{id}")
	public ApiResponse<UserResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(adminUserService.getUser(id));
	}

	@PostMapping("/{id}/avatar")
	public ApiResponse<UserResponse> uploadAvatar(
			@PathVariable Long id,
			@RequestPart("file") MultipartFile file) {
		return ApiResponse.ok("Tải ảnh đại diện thành công", adminUserService.uploadAvatar(id, file));
	}

	@PutMapping("/{id}")
	public ApiResponse<UserResponse> update(
			@PathVariable Long id,
			@Valid @RequestBody AdminUpdateUserRequest request) {
		return ApiResponse.ok("Cập nhật người dùng thành công", adminUserService.updateUser(id, request));
	}

	@PatchMapping("/{id}/status")
	public ApiResponse<UserResponse> updateStatus(
			@PathVariable Long id,
			@Valid @RequestBody UpdateUserStatusRequest request,
			Authentication authentication) {
		return ApiResponse.ok("Cập nhật trạng thái thành công", adminUserService.updateStatus(id, request, authentication));
	}
}
