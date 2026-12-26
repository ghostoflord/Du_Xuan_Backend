package com.duxuan.backend.category;

import com.duxuan.backend.category.dto.CategoryRequest;
import com.duxuan.backend.category.dto.CategoryResponse;
import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/admin/categories")
public class AdminCategoryController {

	private final CategoryService categoryService;

	public AdminCategoryController(CategoryService categoryService) {
		this.categoryService = categoryService;
	}

	@GetMapping
	public ApiResponse<PageResponse<CategoryResponse>> list(
			@RequestParam(required = false) String q,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "10") int size) {
		return ApiResponse.ok(categoryService.listAdmin(q, page, size));
	}

	@GetMapping("/{id}")
	public ApiResponse<CategoryResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(categoryService.getAdmin(id));
	}

	@PostMapping
	public ApiResponse<CategoryResponse> create(@Valid @RequestBody CategoryRequest request) {
		return ApiResponse.ok("Tạo danh mục thành công", categoryService.create(request));
	}

	@PutMapping("/{id}")
	public ApiResponse<CategoryResponse> update(
			@PathVariable Long id,
			@Valid @RequestBody CategoryRequest request) {
		return ApiResponse.ok("Cập nhật danh mục thành công", categoryService.update(id, request));
	}

	@DeleteMapping("/{id}")
	public ApiResponse<Void> delete(@PathVariable Long id) {
		categoryService.delete(id);
		return ApiResponse.ok("Xóa danh mục thành công", null);
	}
}
