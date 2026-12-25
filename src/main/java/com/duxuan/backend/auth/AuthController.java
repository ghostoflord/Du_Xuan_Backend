package com.duxuan.backend.auth;

import com.duxuan.backend.auth.dto.LoginRequest;
import com.duxuan.backend.auth.dto.RegisterRequest;
import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.user.dto.UserResponse;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

	private final AuthService authService;

	public AuthController(AuthService authService) {
		this.authService = authService;
	}

	@PostMapping("/register")
	public ApiResponse<UserResponse> register(
			@Valid @RequestBody RegisterRequest request,
			HttpServletResponse response) {
		return ApiResponse.ok("Đăng ký thành công", authService.register(request, response));
	}

	@PostMapping("/login")
	public ApiResponse<UserResponse> login(
			@Valid @RequestBody LoginRequest request,
			HttpServletResponse response) {
		return ApiResponse.ok("Đăng nhập thành công", authService.login(request, response));
	}

	@PostMapping("/logout")
	public ApiResponse<Void> logout(HttpServletResponse response) {
		authService.logout(response);
		return ApiResponse.ok("Đăng xuất thành công", null);
	}
}
