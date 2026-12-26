package com.duxuan.backend.category.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CategoryRequest {

	@NotBlank(message = "Tên danh mục không được để trống")
	@Size(max = 100, message = "Tên danh mục tối đa 100 ký tự")
	private String name;

	@NotBlank(message = "Slug không được để trống")
	@Size(max = 120, message = "Slug tối đa 120 ký tự")
	private String slug;

	private String description;
}
