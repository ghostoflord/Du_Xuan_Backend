package com.duxuan.backend.user.dto;

import com.duxuan.backend.user.UserStatus;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateUserStatusRequest {

	@NotNull(message = "Trạng thái không được để trống")
	private UserStatus status;
}
