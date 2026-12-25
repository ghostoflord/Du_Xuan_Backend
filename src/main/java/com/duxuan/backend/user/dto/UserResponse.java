package com.duxuan.backend.user.dto;

import com.duxuan.backend.user.User;
import com.duxuan.backend.user.UserStatus;
import java.time.LocalDateTime;
import java.util.List;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class UserResponse {

	private final Long id;
	private final String fullName;
	private final String email;
	private final String avatarUrl;
	private final String phone;
	private final UserStatus status;
	private final List<String> roles;
	private final LocalDateTime createdAt;
	private final LocalDateTime updatedAt;

	public static UserResponse from(User user) {
		return UserResponse.builder()
				.id(user.getId())
				.fullName(user.getFullName())
				.email(user.getEmail())
				.avatarUrl(user.getAvatarUrl())
				.phone(user.getPhone())
				.status(user.getStatus())
				.roles(user.getRoles().stream().map(role -> role.getName()).sorted().toList())
				.createdAt(user.getCreatedAt())
				.updatedAt(user.getUpdatedAt())
				.build();
	}
}
