package com.duxuan.backend.category.dto;

import com.duxuan.backend.category.Category;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class CategoryResponse {

	private final Long id;
	private final String name;
	private final String slug;
	private final String description;

	public static CategoryResponse from(Category category) {
		return CategoryResponse.builder()
				.id(category.getId())
				.name(category.getName())
				.slug(category.getSlug())
				.description(category.getDescription())
				.build();
	}
}
