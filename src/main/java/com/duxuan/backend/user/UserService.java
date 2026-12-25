package com.duxuan.backend.user;

import com.duxuan.backend.auth.security.AuthUserPrincipal;
import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.user.dto.UpdateProfileRequest;
import com.duxuan.backend.user.dto.UserResponse;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class UserService {

	private final UserRepository userRepository;

	public UserService(UserRepository userRepository) {
		this.userRepository = userRepository;
	}

	@Transactional(readOnly = true)
	public UserResponse getCurrentUser(Authentication authentication) {
		return UserResponse.from(requireCurrentUser(authentication));
	}

	@Transactional
	public UserResponse updateCurrentUser(Authentication authentication, UpdateProfileRequest request) {
		User user = requireCurrentUser(authentication);
		user.setFullName(request.getFullName().trim());
		user.setPhone(blankToNull(request.getPhone()));
		user.setAvatarUrl(blankToNull(request.getAvatarUrl()));
		return UserResponse.from(userRepository.save(user));
	}

	private User requireCurrentUser(Authentication authentication) {
		if (authentication == null || !(authentication.getPrincipal() instanceof AuthUserPrincipal principal)) {
			throw new BusinessException(ErrorCode.UNAUTHORIZED, "Chưa xác thực", HttpStatus.UNAUTHORIZED);
		}
		return userRepository.findWithRolesById(principal.getId())
				.orElseThrow(() -> new BusinessException(
						ErrorCode.UNAUTHORIZED,
						"Tài khoản không còn hiệu lực",
						HttpStatus.UNAUTHORIZED));
	}

	private String blankToNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}
}
