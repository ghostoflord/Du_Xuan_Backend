package com.duxuan.backend.province.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class ProvinceRequest {

	@NotBlank(message = "Mã tỉnh không được để trống")
	@Size(max = 20, message = "Mã tỉnh tối đa 20 ký tự")
	private String code;

	@NotBlank(message = "Tên tỉnh không được để trống")
	@Size(max = 100, message = "Tên tỉnh tối đa 100 ký tự")
	private String name;

	private String description;
}
