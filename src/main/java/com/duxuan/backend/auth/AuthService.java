package com.duxuan.backend.auth;

import com.duxuan.backend.auth.dto.LoginRequest;
import com.duxuan.backend.auth.dto.RegisterRequest;
import com.duxuan.backend.auth.jwt.JwtCookieService;
import com.duxuan.backend.auth.jwt.JwtService;
import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.user.Role;
import com.duxuan.backend.user.RoleRepository;
import com.duxuan.backend.user.User;
import com.duxuan.backend.user.UserRepository;
import com.duxuan.backend.user.UserStatus;
import com.duxuan.backend.user.dto.UserResponse;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Locale;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AuthService {

	private final UserRepository userRepository;
	private final RoleRepository roleRepository;
	private final PasswordEncoder passwordEncoder;
	private final JwtService jwtService;
	private final JwtCookieService jwtCookieService;

	public AuthService(
			UserRepository userRepository,
			RoleRepository roleRepository,
			PasswordEncoder passwordEncoder,
			JwtService jwtService,
			JwtCookieService jwtCookieService) {
		this.userRepository = userRepository;
		this.roleRepository = roleRepository;
		this.passwordEncoder = passwordEncoder;
		this.jwtService = jwtService;
		this.jwtCookieService = jwtCookieService;
	}

	@Transactional
	public UserResponse register(RegisterRequest request, HttpServletResponse response) {
		String email = normalizeEmail(request.getEmail());
		if (userRepository.existsByEmail(email)) {
			throw new BusinessException(ErrorCode.CONFLICT, "Email đã được sử dụng", HttpStatus.CONFLICT);
		}

		Role userRole = roleRepository.findByName("USER")
				.orElseThrow(() -> new BusinessException(
						ErrorCode.INTERNAL_ERROR,
						"Thiếu role USER trong hệ thống",
						HttpStatus.INTERNAL_SERVER_ERROR));

		User user = new User();
		user.setFullName(request.getFullName().trim());
		user.setEmail(email);
		user.setPasswordHash(passwordEncoder.encode(request.getPassword()));
		user.setPhone(blankToNull(request.getPhone()));
		user.setStatus(UserStatus.ACTIVE);
		user.getRoles().add(userRole);

		User saved = userRepository.save(user);
		issueCookie(saved, response);
		return UserResponse.from(saved);
	}

	@Transactional(readOnly = true)
	public UserResponse login(LoginRequest request, HttpServletResponse response) {
		User user = userRepository.findByEmail(normalizeEmail(request.getEmail()))
				.orElseThrow(() -> new BusinessException(
						ErrorCode.INVALID_CREDENTIALS,
						"Email hoặc mật khẩu không đúng",
						HttpStatus.UNAUTHORIZED));

		if (!passwordEncoder.matches(request.getPassword(), user.getPasswordHash())) {
			throw new BusinessException(
					ErrorCode.INVALID_CREDENTIALS,
					"Email hoặc mật khẩu không đúng",
					HttpStatus.UNAUTHORIZED);
		}

		if (user.getStatus() == UserStatus.BLOCKED) {
			throw new BusinessException(
					ErrorCode.ACCOUNT_BLOCKED,
					"Tài khoản đã bị khóa",
					HttpStatus.FORBIDDEN);
		}

		issueCookie(user, response);
		return UserResponse.from(user);
	}

	public void logout(HttpServletResponse response) {
		jwtCookieService.clearAccessToken(response);
	}

	private void issueCookie(User user, HttpServletResponse response) {
		jwtCookieService.writeAccessToken(response, jwtService.createToken(user));
	}

	private String normalizeEmail(String email) {
		return email.trim().toLowerCase(Locale.ROOT);
	}

	private String blankToNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}
}
