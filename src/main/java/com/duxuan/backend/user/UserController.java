package com.duxuan.backend.user;

import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.user.dto.UpdateProfileRequest;
import com.duxuan.backend.user.dto.UserResponse;
import jakarta.validation.Valid;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/users")
public class UserController {

	private final UserService userService;

	public UserController(UserService userService) {
		this.userService = userService;
	}

	@GetMapping("/me")
	public ApiResponse<UserResponse> me(Authentication authentication) {
		return ApiResponse.ok(userService.getCurrentUser(authentication));
	}

	@PutMapping("/me")
	public ApiResponse<UserResponse> updateMe(
			Authentication authentication,
			@Valid @RequestBody UpdateProfileRequest request) {
		return ApiResponse.ok("Cập nhật hồ sơ thành công", userService.updateCurrentUser(authentication, request));
	}
}
