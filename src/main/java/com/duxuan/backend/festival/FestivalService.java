package com.duxuan.backend.festival;

import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.destination.Destination;
import com.duxuan.backend.destination.DestinationRepository;
import com.duxuan.backend.destination.LocalImageStorage;
import com.duxuan.backend.festival.dto.FestivalDetailResponse;
import com.duxuan.backend.festival.dto.FestivalRequest;
import com.duxuan.backend.festival.dto.FestivalSummaryResponse;
import com.duxuan.backend.festival.dto.UpdateFestivalStatusRequest;
import jakarta.persistence.criteria.Predicate;
import java.time.LocalDate;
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
public class FestivalService {

	private final FestivalRepository festivalRepository;
	private final DestinationRepository destinationRepository;
	private final LocalImageStorage localImageStorage;

	public FestivalService(
			FestivalRepository festivalRepository,
			DestinationRepository destinationRepository,
			LocalImageStorage localImageStorage) {
		this.festivalRepository = festivalRepository;
		this.destinationRepository = destinationRepository;
		this.localImageStorage = localImageStorage;
	}

	@Transactional(readOnly = true)
	public PageResponse<FestivalSummaryResponse> listPublic(String q, int page, int size) {
		return list(q, FestivalStatus.PUBLISHED, page, size);
	}

	@Transactional(readOnly = true)
	public FestivalDetailResponse getPublic(Long id) {
		Festival festival = festivalRepository.findWithDetailsByIdAndStatus(id, FestivalStatus.PUBLISHED)
				.orElseThrow(this::notFound);
		return FestivalDetailResponse.from(festival, true);
	}

	@Transactional(readOnly = true)
	public PageResponse<FestivalSummaryResponse> listAdmin(String q, FestivalStatus status, int page, int size) {
		return list(q, status, page, size);
	}

	@Transactional(readOnly = true)
	public FestivalDetailResponse getAdmin(Long id) {
		return FestivalDetailResponse.from(requireDetails(id), false);
	}

	@Transactional
	public FestivalDetailResponse create(FestivalRequest request) {
		Festival festival = new Festival();
		apply(festival, request);
		festival.setStatus(FestivalStatus.DRAFT);
		Festival saved = festivalRepository.save(festival);
		return FestivalDetailResponse.from(requireDetails(saved.getId()), false);
	}

	@Transactional
	public FestivalDetailResponse update(Long id, FestivalRequest request) {
		Festival festival = requireDetails(id);
		apply(festival, request);
		festivalRepository.save(festival);
		return FestivalDetailResponse.from(requireDetails(id), false);
	}

	@Transactional
	public FestivalDetailResponse updateStatus(Long id, UpdateFestivalStatusRequest request) {
		Festival festival = requireDetails(id);
		festival.setStatus(request.getStatus());
		festivalRepository.save(festival);
		return FestivalDetailResponse.from(requireDetails(id), false);
	}

	@Transactional
	public FestivalDetailResponse uploadImage(Long id, MultipartFile file) {
		Festival festival = requireDetails(id);
		String previousUrl = festival.getImageUrl();
		String imageUrl = localImageStorage.storeFestivalImage(file);
		festival.setImageUrl(imageUrl);
		festivalRepository.save(festival);
		localImageStorage.deleteIfLocal(previousUrl);
		return FestivalDetailResponse.from(requireDetails(id), false);
	}

	private PageResponse<FestivalSummaryResponse> list(String q, FestivalStatus status, int page, int size) {
		int safePage = Math.max(page, 1);
		int safeSize = Math.min(Math.max(size, 1), 50);
		PageRequest pageable = PageRequest.of(safePage - 1, safeSize, Sort.by(Sort.Direction.ASC, "startDate"));
		Page<Festival> result = festivalRepository.findAll(buildSpec(q, status), pageable);
		return PageResponse.<FestivalSummaryResponse>builder()
				.items(result.getContent().stream().map(FestivalSummaryResponse::from).toList())
				.page(safePage)
				.size(safeSize)
				.totalItems(result.getTotalElements())
				.totalPages(result.getTotalPages())
				.build();
	}

	private void apply(Festival festival, FestivalRequest request) {
		validateDates(request.getStartDate(), request.getEndDate());
		festival.setName(request.getName().trim());
		festival.setDescription(blankToNull(request.getDescription()));
		festival.setStartDate(request.getStartDate());
		festival.setEndDate(request.getEndDate());
		festival.setDestinations(resolveDestinations(request.getDestinationIds()));
	}

	private Set<Destination> resolveDestinations(List<Long> destinationIds) {
		if (destinationIds == null || destinationIds.isEmpty()) {
			return new HashSet<>();
		}
		List<Destination> destinations = destinationRepository.findAllById(destinationIds);
		if (destinations.size() != new HashSet<>(destinationIds).size()) {
			throw new BusinessException(ErrorCode.BAD_REQUEST, "Địa điểm không hợp lệ", HttpStatus.BAD_REQUEST);
		}
		return new HashSet<>(destinations);
	}

	private void validateDates(LocalDate startDate, LocalDate endDate) {
		if (endDate.isBefore(startDate)) {
			throw new BusinessException(
					ErrorCode.VALIDATION_ERROR, "Ngày kết thúc không được trước ngày bắt đầu", HttpStatus.BAD_REQUEST);
		}
	}

	private Specification<Festival> buildSpec(String q, FestivalStatus status) {
		return (root, query, cb) -> {
			List<Predicate> predicates = new ArrayList<>();
			if (q != null && !q.isBlank()) {
				String like = "%" + q.trim().toLowerCase(Locale.ROOT) + "%";
				predicates.add(cb.like(cb.lower(root.get("name")), like));
			}
			if (status != null) {
				predicates.add(cb.equal(root.get("status"), status));
			}
			return cb.and(predicates.toArray(Predicate[]::new));
		};
	}

	private Festival requireDetails(Long id) {
		return festivalRepository.findWithDetailsById(id).orElseThrow(this::notFound);
	}

	private String blankToNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}

	private BusinessException notFound() {
		return new BusinessException(ErrorCode.NOT_FOUND, "Không tìm thấy lễ hội", HttpStatus.NOT_FOUND);
	}
}
