package com.duxuan.backend.user;

import com.duxuan.backend.auth.security.AuthUserPrincipal;
import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.destination.LocalImageStorage;
import com.duxuan.backend.user.dto.AdminCreateUserRequest;
import com.duxuan.backend.user.dto.AdminUpdateUserRequest;
import com.duxuan.backend.user.dto.UpdateUserStatusRequest;
import com.duxuan.backend.user.dto.UserResponse;
import jakarta.persistence.criteria.Join;
import jakarta.persistence.criteria.JoinType;
import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

@Service
public class AdminUserService {

	private final UserRepository userRepository;
	private final RoleRepository roleRepository;
	private final PasswordEncoder passwordEncoder;
	private final LocalImageStorage localImageStorage;

	public AdminUserService(
			UserRepository userRepository,
			RoleRepository roleRepository,
			PasswordEncoder passwordEncoder,
			LocalImageStorage localImageStorage) {
		this.userRepository = userRepository;
		this.roleRepository = roleRepository;
		this.passwordEncoder = passwordEncoder;
		this.localImageStorage = localImageStorage;
	}

	@Transactional(readOnly = true)
	public PageResponse<UserResponse> listUsers(String q, UserStatus status, String role, int page, int size) {
		int safePage = Math.max(page, 1);
		int safeSize = Math.min(Math.max(size, 1), 50);
		PageRequest pageable = PageRequest.of(safePage - 1, safeSize, Sort.by(Sort.Direction.DESC, "createdAt"));
		Page<User> result = userRepository.findAll(buildSpec(q, status, role), pageable);
		List<UserResponse> items = result.getContent().stream()
				.map(user -> userRepository.findWithRolesById(user.getId()).orElse(user))
				.map(UserResponse::from)
				.toList();
		return PageResponse.<UserResponse>builder()
				.items(items)
				.page(safePage)
				.size(safeSize)
				.totalItems(result.getTotalElements())
				.totalPages(result.getTotalPages())
				.build();
	}

	@Transactional(readOnly = true)
	public UserResponse getUser(Long id) {
		return UserResponse.from(requireUser(id));
	}

	@Transactional
	public UserResponse createUser(AdminCreateUserRequest request) {
		String email = request.getEmail().trim().toLowerCase(Locale.ROOT);
		if (userRepository.existsByEmail(email)) {
			throw new BusinessException(ErrorCode.CONFLICT, "Email đã được sử dụng", HttpStatus.CONFLICT);
		}

		String roleName = blankToNull(request.getRole()) == null ? "USER" : request.getRole().trim().toUpperCase(Locale.ROOT);
		if (!"USER".equals(roleName) && !"ADMIN".equals(roleName)) {
			throw new BusinessException(ErrorCode.BAD_REQUEST, "Vai trò chỉ nhận USER hoặc ADMIN", HttpStatus.BAD_REQUEST);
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
		if ("ADMIN".equals(roleName)) {
			Role adminRole = roleRepository.findByName("ADMIN")
					.orElseThrow(() -> new BusinessException(
							ErrorCode.INTERNAL_ERROR,
							"Thiếu role ADMIN trong hệ thống",
							HttpStatus.INTERNAL_SERVER_ERROR));
			user.getRoles().add(adminRole);
		}

		return UserResponse.from(userRepository.save(user));
	}

	@Transactional
	public UserResponse uploadAvatar(Long id, MultipartFile file) {
		User user = requireUser(id);
		String previousUrl = user.getAvatarUrl();
		String avatarUrl = localImageStorage.storeAvatarImage(file);
		user.setAvatarUrl(avatarUrl);
		UserResponse response = UserResponse.from(userRepository.save(user));
		localImageStorage.deleteIfLocal(previousUrl);
		return response;
	}

	@Transactional
	public UserResponse updateUser(Long id, AdminUpdateUserRequest request) {
		User user = requireUser(id);
		user.setFullName(request.getFullName().trim());
		user.setPhone(blankToNull(request.getPhone()));
		user.setAvatarUrl(blankToNull(request.getAvatarUrl()));
		return UserResponse.from(userRepository.save(user));
	}

	@Transactional
	public UserResponse updateStatus(Long id, UpdateUserStatusRequest request, Authentication authentication) {
		User user = requireUser(id);
		if (authentication != null && authentication.getPrincipal() instanceof AuthUserPrincipal principal
				&& principal.getId().equals(id) && request.getStatus() == UserStatus.BLOCKED) {
			throw new BusinessException(
					ErrorCode.BAD_REQUEST,
					"Không thể tự khóa tài khoản đang đăng nhập",
					HttpStatus.BAD_REQUEST);
		}
		user.setStatus(request.getStatus());
		return UserResponse.from(userRepository.save(user));
	}

	private User requireUser(Long id) {
		return userRepository.findWithRolesById(id)
				.orElseThrow(() -> new BusinessException(
						ErrorCode.NOT_FOUND,
						"Không tìm thấy người dùng",
						HttpStatus.NOT_FOUND));
	}

	private Specification<User> buildSpec(String q, UserStatus status, String role) {
		return (root, query, cb) -> {
			if (query != null) {
				query.distinct(true);
			}
			List<Predicate> predicates = new ArrayList<>();
			if (q != null && !q.isBlank()) {
				String like = "%" + q.trim().toLowerCase() + "%";
				predicates.add(cb.or(
						cb.like(cb.lower(root.get("email")), like),
						cb.like(cb.lower(root.get("fullName")), like)));
			}
			if (status != null) {
				predicates.add(cb.equal(root.get("status"), status));
			}
			if (role != null && !role.isBlank()) {
				Join<User, Role> roles = root.join("roles", JoinType.INNER);
				predicates.add(cb.equal(roles.get("name"), role.trim().toUpperCase()));
			}
			return cb.and(predicates.toArray(Predicate[]::new));
		};
	}

	private String blankToNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}
}
