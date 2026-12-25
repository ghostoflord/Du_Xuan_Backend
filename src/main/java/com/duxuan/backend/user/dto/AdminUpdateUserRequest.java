package com.duxuan.backend.user.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class AdminUpdateUserRequest {

	@NotBlank(message = "Họ tên không được để trống")
	@Size(max = 100, message = "Họ tên tối đa 100 ký tự")
	private String fullName;

	@Size(max = 20, message = "Số điện thoại tối đa 20 ký tự")
	private String phone;

	@Size(max = 500, message = "Avatar URL tối đa 500 ký tự")
	private String avatarUrl;
}
