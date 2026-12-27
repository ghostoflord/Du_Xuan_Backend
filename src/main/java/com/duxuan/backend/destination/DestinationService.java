package com.duxuan.backend.destination;

import com.duxuan.backend.category.Category;
import com.duxuan.backend.category.CategoryRepository;
import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.destination.dto.DestinationDetailResponse;
import com.duxuan.backend.destination.dto.DestinationImageResponse;
import com.duxuan.backend.destination.dto.DestinationRequest;
import com.duxuan.backend.destination.dto.DestinationSummaryResponse;
import com.duxuan.backend.destination.dto.UpdateDestinationImageRequest;
import com.duxuan.backend.destination.dto.UpdateDestinationStatusRequest;
import com.duxuan.backend.province.Province;
import com.duxuan.backend.province.ProvinceRepository;
import com.duxuan.backend.province.ProvinceStatus;
import jakarta.persistence.criteria.JoinType;
import jakarta.persistence.criteria.Predicate;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

@Service
public class DestinationService {

	private final DestinationRepository destinationRepository;
	private final DestinationImageRepository destinationImageRepository;
	private final ProvinceRepository provinceRepository;
	private final CategoryRepository categoryRepository;
	private final LocalImageStorage localImageStorage;

	public DestinationService(
			DestinationRepository destinationRepository,
			DestinationImageRepository destinationImageRepository,
			ProvinceRepository provinceRepository,
			CategoryRepository categoryRepository,
			LocalImageStorage localImageStorage) {
		this.destinationRepository = destinationRepository;
		this.destinationImageRepository = destinationImageRepository;
		this.provinceRepository = provinceRepository;
		this.categoryRepository = categoryRepository;
		this.localImageStorage = localImageStorage;
	}

	@Transactional(readOnly = true)
	public PageResponse<DestinationSummaryResponse> listPublic(
			String q, Long provinceId, Long categoryId, int page, int size) {
		return list(q, provinceId, categoryId, DestinationStatus.PUBLISHED, true, page, size);
	}

	@Transactional(readOnly = true)
	public DestinationDetailResponse getPublic(Long id) {
		Destination destination = destinationRepository.findWithDetailsByIdAndStatus(id, DestinationStatus.PUBLISHED)
				.filter(item -> item.getProvince().getStatus() == ProvinceStatus.ACTIVE)
				.orElseThrow(this::notFound);
		return DestinationDetailResponse.from(destination);
	}

	@Transactional(readOnly = true)
	public PageResponse<DestinationSummaryResponse> listAdmin(
			String q, Long provinceId, Long categoryId, DestinationStatus status, int page, int size) {
		return list(q, provinceId, categoryId, status, false, page, size);
	}

	@Transactional(readOnly = true)
	public DestinationDetailResponse getAdmin(Long id) {
		return DestinationDetailResponse.from(requireDetails(id));
	}

	@Transactional
	public DestinationDetailResponse create(DestinationRequest request) {
		String slug = normalizeSlug(request.getSlug());
		if (destinationRepository.existsBySlug(slug)) {
			throw duplicateSlug();
		}
		Destination destination = new Destination();
		apply(destination, request, slug);
		destination.setStatus(DestinationStatus.DRAFT);
		Destination saved = destinationRepository.save(destination);
		return DestinationDetailResponse.from(requireDetails(saved.getId()));
	}

	@Transactional
	public DestinationDetailResponse update(Long id, DestinationRequest request) {
		Destination destination = requireDetails(id);
		String slug = normalizeSlug(request.getSlug());
		if (destinationRepository.existsBySlugAndIdNot(slug, id)) {
			throw duplicateSlug();
		}
		apply(destination, request, slug);
		destinationRepository.save(destination);
		return DestinationDetailResponse.from(requireDetails(id));
	}

	@Transactional
	public DestinationDetailResponse updateStatus(Long id, UpdateDestinationStatusRequest request) {
		Destination destination = requireDetails(id);
		destination.setStatus(request.getStatus());
		destinationRepository.save(destination);
		return DestinationDetailResponse.from(requireDetails(id));
	}

	@Transactional
	public DestinationImageResponse addImage(Long destinationId, MultipartFile file, String caption) {
		Destination destination = requireDetails(destinationId);
		String imageUrl = localImageStorage.storeDestinationImage(file);
		DestinationImage image = new DestinationImage();
		image.setDestination(destination);
		image.setImageUrl(imageUrl);
		image.setCaption(blankToNull(caption));
		image.setDisplayOrder((int) destinationImageRepository.countByDestinationId(destinationId));
		image.setThumbnail(destination.getImages().isEmpty());
		return DestinationImageResponse.from(destinationImageRepository.save(image));
	}

	@Transactional
	public DestinationImageResponse updateImage(Long destinationId, Long imageId, UpdateDestinationImageRequest request) {
		Destination destination = requireDetails(destinationId);
		DestinationImage image = destinationImageRepository.findByIdAndDestinationId(imageId, destinationId)
				.orElseThrow(() -> new BusinessException(ErrorCode.NOT_FOUND, "Không tìm thấy ảnh", HttpStatus.NOT_FOUND));
		if (request.getCaption() != null) {
			image.setCaption(blankToNull(request.getCaption()));
		}
		if (request.getDisplayOrder() != null) {
			image.setDisplayOrder(Math.max(request.getDisplayOrder(), 0));
		}
		if (Boolean.TRUE.equals(request.getThumbnail())) {
			destination.getImages().forEach(item -> item.setThumbnail(false));
			image.setThumbnail(true);
		} else if (Boolean.FALSE.equals(request.getThumbnail()) && image.isThumbnail()) {
			image.setThumbnail(false);
		}
		return DestinationImageResponse.from(destinationImageRepository.save(image));
	}

	@Transactional
	public void deleteImage(Long destinationId, Long imageId) {
		requireDetails(destinationId);
		DestinationImage image = destinationImageRepository.findByIdAndDestinationId(imageId, destinationId)
				.orElseThrow(() -> new BusinessException(ErrorCode.NOT_FOUND, "Không tìm thấy ảnh", HttpStatus.NOT_FOUND));
		boolean wasThumbnail = image.isThumbnail();
		String imageUrl = image.getImageUrl();
		destinationImageRepository.delete(image);
		localImageStorage.deleteIfLocal(imageUrl);
		if (wasThumbnail) {
			destinationImageRepository.findByDestinationIdOrderByDisplayOrderAscIdAsc(destinationId).stream()
					.findFirst()
					.ifPresent(next -> {
						next.setThumbnail(true);
						destinationImageRepository.save(next);
					});
		}
	}

	private PageResponse<DestinationSummaryResponse> list(
			String q,
			Long provinceId,
			Long categoryId,
			DestinationStatus status,
			boolean publicOnly,
			int page,
			int size) {
		int safePage = Math.max(page, 1);
		int safeSize = Math.min(Math.max(size, 1), 50);
		PageRequest pageable = PageRequest.of(safePage - 1, safeSize, Sort.by(Sort.Direction.DESC, "updatedAt"));
		Page<Destination> result = destinationRepository.findAll(
				buildSpec(q, provinceId, categoryId, status, publicOnly), pageable);
		List<DestinationSummaryResponse> items = result.getContent().stream()
				.map(destination -> destinationRepository.findWithDetailsById(destination.getId()).orElse(destination))
				.map(DestinationSummaryResponse::from)
				.toList();
		return PageResponse.<DestinationSummaryResponse>builder()
				.items(items)
				.page(safePage)
				.size(safeSize)
				.totalItems(result.getTotalElements())
				.totalPages(result.getTotalPages())
				.build();
	}

	private void apply(Destination destination, DestinationRequest request, String slug) {
		Province province = provinceRepository.findById(request.getProvinceId())
				.orElseThrow(() -> new BusinessException(
						ErrorCode.NOT_FOUND, "Không tìm thấy tỉnh/thành", HttpStatus.NOT_FOUND));
		validateCoordinates(request.getLatitude(), request.getLongitude());
		destination.setProvince(province);
		destination.setName(request.getName().trim());
		destination.setSlug(slug);
		destination.setAddress(blankToNull(request.getAddress()));
		destination.setDescription(blankToNull(request.getDescription()));
		destination.setLatitude(request.getLatitude());
		destination.setLongitude(request.getLongitude());
		destination.setOpeningHours(blankToNull(request.getOpeningHours()));
		destination.setTicketPrice(request.getTicketPrice());
		destination.setCategories(resolveCategories(request.getCategoryIds()));
	}

	private Set<Category> resolveCategories(List<Long> categoryIds) {
		if (categoryIds == null || categoryIds.isEmpty()) {
			return new HashSet<>();
		}
		List<Category> categories = categoryRepository.findAllById(categoryIds);
		if (categories.size() != new HashSet<>(categoryIds).size()) {
			throw new BusinessException(ErrorCode.BAD_REQUEST, "Danh mục không hợp lệ", HttpStatus.BAD_REQUEST);
		}
		return new HashSet<>(categories);
	}

	private void validateCoordinates(BigDecimal latitude, BigDecimal longitude) {
		if (latitude == null && longitude == null) {
			return;
		}
		if (latitude == null || longitude == null) {
			throw new BusinessException(
					ErrorCode.VALIDATION_ERROR, "Cần nhập đủ vĩ độ và kinh độ", HttpStatus.BAD_REQUEST);
		}
		if (latitude.compareTo(BigDecimal.valueOf(-90)) < 0 || latitude.compareTo(BigDecimal.valueOf(90)) > 0) {
			throw new BusinessException(ErrorCode.VALIDATION_ERROR, "Vĩ độ phải từ -90 đến 90", HttpStatus.BAD_REQUEST);
		}
		if (longitude.compareTo(BigDecimal.valueOf(-180)) < 0 || longitude.compareTo(BigDecimal.valueOf(180)) > 0) {
			throw new BusinessException(ErrorCode.VALIDATION_ERROR, "Kinh độ phải từ -180 đến 180", HttpStatus.BAD_REQUEST);
		}
	}

	private Specification<Destination> buildSpec(
			String q, Long provinceId, Long categoryId, DestinationStatus status, boolean publicOnly) {
		return (root, query, cb) -> {
			if (query != null) {
				query.distinct(true);
			}
			List<Predicate> predicates = new ArrayList<>();
			if (q != null && !q.isBlank()) {
				String like = "%" + q.trim().toLowerCase(Locale.ROOT) + "%";
				predicates.add(cb.or(
						cb.like(cb.lower(root.get("name")), like),
						cb.like(cb.lower(root.get("address")), like),
						cb.like(cb.lower(root.get("slug")), like)));
			}
			if (provinceId != null) {
				predicates.add(cb.equal(root.get("province").get("id"), provinceId));
			}
			if (categoryId != null) {
				predicates.add(cb.equal(root.join("categories", JoinType.INNER).get("id"), categoryId));
			}
			if (status != null) {
				predicates.add(cb.equal(root.get("status"), status));
			}
			if (publicOnly) {
				predicates.add(cb.equal(root.get("status"), DestinationStatus.PUBLISHED));
				predicates.add(cb.equal(root.get("province").get("status"), ProvinceStatus.ACTIVE));
			}
			return cb.and(predicates.toArray(Predicate[]::new));
		};
	}

	private Destination requireDetails(Long id) {
		return destinationRepository.findWithDetailsById(id).orElseThrow(this::notFound);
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

	private BusinessException notFound() {
		return new BusinessException(ErrorCode.NOT_FOUND, "Không tìm thấy địa điểm", HttpStatus.NOT_FOUND);
	}

	private BusinessException duplicateSlug() {
		return new BusinessException(ErrorCode.CONFLICT, "Slug địa điểm đã tồn tại", HttpStatus.CONFLICT);
	}
}
