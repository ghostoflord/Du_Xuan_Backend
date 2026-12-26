package com.duxuan.backend.category;

import com.duxuan.backend.category.dto.CategoryResponse;
import com.duxuan.backend.common.ApiResponse;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/categories")
public class CategoryController {

	private final CategoryService categoryService;

	public CategoryController(CategoryService categoryService) {
		this.categoryService = categoryService;
	}

	@GetMapping
	public ApiResponse<List<CategoryResponse>> list(@RequestParam(required = false) String q) {
		return ApiResponse.ok(categoryService.listPublic(q));
	}

	@GetMapping("/{id}")
	public ApiResponse<CategoryResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(categoryService.getPublic(id));
	}
}
