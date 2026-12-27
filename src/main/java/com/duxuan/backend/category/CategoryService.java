package com.duxuan.backend.category;

import com.duxuan.backend.category.dto.CategoryRequest;
import com.duxuan.backend.category.dto.CategoryResponse;
import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.common.PageResponse;
import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class CategoryService {

	private final CategoryRepository categoryRepository;
	private final com.duxuan.backend.destination.DestinationRepository destinationRepository;

	public CategoryService(
			CategoryRepository categoryRepository,
			com.duxuan.backend.destination.DestinationRepository destinationRepository) {
		this.categoryRepository = categoryRepository;
		this.destinationRepository = destinationRepository;
	}

	@Transactional(readOnly = true)
	public List<CategoryResponse> listPublic(String q) {
		if (q == null || q.isBlank()) {
			return categoryRepository.findAllByOrderByNameAsc().stream()
					.map(CategoryResponse::from)
					.toList();
		}
		return categoryRepository.findAll(searchSpec(q), Sort.by(Sort.Direction.ASC, "name")).stream()
				.map(CategoryResponse::from)
				.toList();
	}

	@Transactional(readOnly = true)
	public CategoryResponse getPublic(Long id) {
		return CategoryResponse.from(requireCategory(id));
	}

	@Transactional(readOnly = true)
	public PageResponse<CategoryResponse> listAdmin(String q, int page, int size) {
		int safePage = Math.max(page, 1);
		int safeSize = Math.min(Math.max(size, 1), 50);
		PageRequest pageable = PageRequest.of(safePage - 1, safeSize, Sort.by(Sort.Direction.ASC, "name"));
		Page<Category> result = categoryRepository.findAll(searchSpec(q), pageable);
		return PageResponse.<CategoryResponse>builder()
				.items(result.getContent().stream().map(CategoryResponse::from).toList())
				.page(safePage)
				.size(safeSize)
				.totalItems(result.getTotalElements())
				.totalPages(result.getTotalPages())
				.build();
	}

	@Transactional(readOnly = true)
	public CategoryResponse getAdmin(Long id) {
		return CategoryResponse.from(requireCategory(id));
	}

	@Transactional
	public CategoryResponse create(CategoryRequest request) {
		String slug = normalizeSlug(request.getSlug());
		if (categoryRepository.existsBySlug(slug)) {
			throw duplicateSlug();
		}
		Category category = new Category();
		apply(category, request, slug);
		return CategoryResponse.from(categoryRepository.save(category));
	}

	@Transactional
	public CategoryResponse update(Long id, CategoryRequest request) {
		Category category = requireCategory(id);
		String slug = normalizeSlug(request.getSlug());
		if (categoryRepository.existsBySlugAndIdNot(slug, id)) {
			throw duplicateSlug();
		}
		apply(category, request, slug);
		return CategoryResponse.from(categoryRepository.save(category));
	}

	@Transactional
	public void delete(Long id) {
		Category category = requireCategory(id);
		if (destinationRepository.existsByCategories_Id(id)) {
			throw new BusinessException(
					ErrorCode.CONFLICT,
					"Không thể xóa danh mục đang được địa điểm sử dụng",
					HttpStatus.CONFLICT);
		}
		categoryRepository.delete(category);
	}

	private void apply(Category category, CategoryRequest request, String slug) {
		category.setName(request.getName().trim());
		category.setSlug(slug);
		category.setDescription(blankToNull(request.getDescription()));
	}

	private Category requireCategory(Long id) {
		return categoryRepository.findById(id)
				.orElseThrow(() -> new BusinessException(
						ErrorCode.NOT_FOUND,
						"Không tìm thấy danh mục",
						HttpStatus.NOT_FOUND));
	}

	private Specification<Category> searchSpec(String q) {
		return (root, query, cb) -> {
			List<Predicate> predicates = new ArrayList<>();
			if (q != null && !q.isBlank()) {
				String like = "%" + q.trim().toLowerCase(Locale.ROOT) + "%";
				predicates.add(cb.or(
						cb.like(cb.lower(root.get("name")), like),
						cb.like(cb.lower(root.get("slug")), like)));
			}
			return cb.and(predicates.toArray(Predicate[]::new));
		};
	}

	private String normalizeSlug(String slug) {
		String normalized = slug.trim().toLowerCase(Locale.ROOT);
		if (!normalized.matches("^[a-z0-9]+(?:-[a-z0-9]+)*$")) {
			throw new BusinessException(
					ErrorCode.VALIDATION_ERROR,
					"Slug chỉ gồm chữ thường, số và dấu gạch ngang",
					HttpStatus.BAD_REQUEST);
		}
		return normalized;
	}

	private String blankToNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}

	private BusinessException duplicateSlug() {
		return new BusinessException(ErrorCode.CONFLICT, "Slug danh mục đã tồn tại", HttpStatus.CONFLICT);
	}
}
