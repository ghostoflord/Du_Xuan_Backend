package com.duxuan.backend.itinerary;

import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.destination.Destination;
import com.duxuan.backend.destination.DestinationRepository;
import com.duxuan.backend.destination.DestinationStatus;
import com.duxuan.backend.itinerary.dto.ItineraryDtos.*;
import com.duxuan.backend.province.ProvinceStatus;
import com.duxuan.backend.user.UserRepository;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class ItineraryService {

	private final ItineraryRepository itineraryRepository;
	private final ItineraryItemRepository itemRepository;
	private final DestinationRepository destinationRepository;
	private final UserRepository userRepository;

	public ItineraryService(
			ItineraryRepository itineraryRepository,
			ItineraryItemRepository itemRepository,
			DestinationRepository destinationRepository,
			UserRepository userRepository) {
		this.itineraryRepository = itineraryRepository;
		this.itemRepository = itemRepository;
		this.destinationRepository = destinationRepository;
		this.userRepository = userRepository;
	}

	@Transactional(readOnly = true)
	public PageResponse<ItinerarySummary> listMine(Long userId, int page, int size) {
		int safePage = Math.max(page, 1);
		int safeSize = Math.min(Math.max(size, 1), 50);
		PageRequest pageable = PageRequest.of(
				safePage - 1, safeSize, Sort.by(Sort.Direction.DESC, "createdAt", "id"));
		Page<Itinerary> result = itineraryRepository.findByUser_Id(userId, pageable);
		Map<Long, Long> counts = new HashMap<>();
		List<Long> ids = result.getContent().stream().map(Itinerary::getId).toList();
		if (!ids.isEmpty()) {
			for (Object[] row : itemRepository.countByItineraries(ids)) {
				counts.put((Long) row[0], (Long) row[1]);
			}
		}
		return PageResponse.<ItinerarySummary>builder()
				.items(result.getContent().stream()
						.map(i -> new ItinerarySummary(
								i.getId(), i.getName(), i.getDescription(), i.getStartDate(), i.getEndDate(),
								i.getNumberOfPeople(), i.getStatus(), counts.getOrDefault(i.getId(), 0L),
								i.getCreatedAt(), i.getUpdatedAt()))
						.toList())
				.page(safePage)
				.size(safeSize)
				.totalItems(result.getTotalElements())
				.totalPages(result.getTotalPages())
				.build();
	}

	@Transactional(readOnly = true)
	public ItineraryDetail get(Long userId, Long id) {
		Itinerary itinerary = itineraryRepository.findByIdAndUser_Id(id, userId)
				.orElseThrow(this::notFound);
		return detail(itinerary);
	}

	@Transactional
	public ItineraryDetail create(Long userId, ItineraryRequest request) {
		validateDates(request);
		Itinerary itinerary = new Itinerary();
		itinerary.setUser(userRepository.getReferenceById(userId));
		apply(itinerary, request);
		return detail(itineraryRepository.saveAndFlush(itinerary));
	}

	@Transactional
	public ItineraryDetail update(Long userId, Long id, ItineraryRequest request) {
		Itinerary itinerary = lock(userId, id);
		validateDates(request);
		boolean outside = itemRepository.findDetails(id).stream()
				.anyMatch(item -> item.getVisitDate().isBefore(request.startDate())
						|| item.getVisitDate().isAfter(request.endDate()));
		if (outside) {
			throw badRequest("Có điểm tham quan nằm ngoài khoảng ngày mới. Hãy chuyển ngày hoặc xóa các điểm đó trước.");
		}
		apply(itinerary, request);
		return saveDetail(itinerary);
	}

	@Transactional
	public void delete(Long userId, Long id) {
		Itinerary itinerary = lock(userId, id);
		itemRepository.deleteByItinerary(id);
		itineraryRepository.delete(itinerary);
	}

	@Transactional
	public ItineraryDetail addItem(Long userId, Long id, ItemRequest request) {
		Itinerary itinerary = lock(userId, id);
		validateVisitDate(itinerary, request.visitDate());
		ItineraryItem item = new ItineraryItem();
		item.setItinerary(itinerary);
		item.setDestination(requirePublishedDestination(request.destinationId()));
		item.setVisitDate(request.visitDate());
		item.setSortOrder(nextOrder(id, request.visitDate()));
		applyItem(item, request);
		itemRepository.saveAndFlush(item);
		return saveDetail(itinerary);
	}

	@Transactional
	public ItineraryDetail updateItem(Long userId, Long id, Long itemId, ItemRequest request) {
		Itinerary itinerary = lock(userId, id);
		ItineraryItem item = requireItem(id, itemId);
		validateVisitDate(itinerary, request.visitDate());
		if (!Objects.equals(item.getDestination().getId(), request.destinationId())) {
			item.setDestination(requirePublishedDestination(request.destinationId()));
		}
		LocalDate previousDate = item.getVisitDate();
		if (!previousDate.equals(request.visitDate())) {
			item.setSortOrder(nextOrder(id, request.visitDate()));
			item.setVisitDate(request.visitDate());
			itemRepository.saveAndFlush(item);
			normalize(id, previousDate);
		}
		applyItem(item, request);
		itemRepository.saveAndFlush(item);
		return saveDetail(itinerary);
	}

	@Transactional
	public ItineraryDetail deleteItem(Long userId, Long id, Long itemId) {
		Itinerary itinerary = lock(userId, id);
		ItineraryItem item = requireItem(id, itemId);
		LocalDate date = item.getVisitDate();
		itemRepository.delete(item);
		itemRepository.flush();
		normalize(id, date);
		return saveDetail(itinerary);
	}

	@Transactional
	public ItineraryDetail reorder(Long userId, Long id, ReorderRequest request) {
		Itinerary itinerary = lock(userId, id);
		validateVisitDate(itinerary, request.visitDate());
		List<ItineraryItem> dayItems =
				itemRepository.findByItinerary_IdAndVisitDateOrderBySortOrderAscIdAsc(id, request.visitDate());
		Map<Long, ItineraryItem> byId = new HashMap<>();
		for (ItineraryItem item : dayItems) {
			byId.put(item.getId(), item);
		}
		List<Long> requested = request.itemIds();
		if (requested.size() != dayItems.size()
				|| new HashSet<>(requested).size() != requested.size()
				|| !byId.keySet().containsAll(requested)) {
			throw badRequest("Danh sách sắp xếp phải gồm đầy đủ các điểm tham quan trong ngày");
		}
		for (int index = 0; index < requested.size(); index++) {
			byId.get(requested.get(index)).setSortOrder(index);
		}
		itemRepository.saveAllAndFlush(new ArrayList<>(dayItems));
		return saveDetail(itinerary);
	}

	private void apply(Itinerary itinerary, ItineraryRequest request) {
		itinerary.setName(request.name().trim());
		itinerary.setDescription(blankToNull(request.description()));
		itinerary.setStartDate(request.startDate());
		itinerary.setEndDate(request.endDate());
		itinerary.setNumberOfPeople(request.numberOfPeople());
		if (request.status() != null) {
			itinerary.setStatus(request.status());
		}
	}

	private void applyItem(ItineraryItem item, ItemRequest request) {
		item.setPlannedStartTime(request.plannedStartTime());
		item.setPlannedDuration(request.plannedDuration());
		item.setNote(blankToNull(request.note()));
	}

	private int nextOrder(Long itineraryId, LocalDate date) {
		return itemRepository.findByItinerary_IdAndVisitDateOrderBySortOrderAscIdAsc(itineraryId, date).stream()
				.mapToInt(ItineraryItem::getSortOrder)
				.max()
				.orElse(-1) + 1;
	}

	private void normalize(Long itineraryId, LocalDate date) {
		List<ItineraryItem> items =
				itemRepository.findByItinerary_IdAndVisitDateOrderBySortOrderAscIdAsc(itineraryId, date);
		for (int index = 0; index < items.size(); index++) {
			items.get(index).setSortOrder(index);
		}
		itemRepository.saveAllAndFlush(items);
	}

	private Destination requirePublishedDestination(Long destinationId) {
		Destination destination = destinationRepository.findById(destinationId)
				.orElseThrow(() -> badRequest("Địa điểm không tồn tại hoặc chưa được công bố"));
		if (!available(destination)) {
			throw badRequest("Địa điểm không tồn tại hoặc chưa được công bố");
		}
		return destination;
	}

	private boolean available(Destination destination) {
		return destination.getStatus() == DestinationStatus.PUBLISHED
				&& destination.getProvince().getStatus() == ProvinceStatus.ACTIVE;
	}

	private Itinerary lock(Long userId, Long id) {
		return itineraryRepository.findOwnedForUpdate(id, userId).orElseThrow(this::notFound);
	}

	private ItineraryItem requireItem(Long itineraryId, Long itemId) {
		return itemRepository.findById(itemId)
				.filter(item -> item.getItinerary().getId().equals(itineraryId))
				.orElseThrow(() -> new BusinessException(
						ErrorCode.NOT_FOUND, "Không tìm thấy điểm tham quan trong lịch trình", HttpStatus.NOT_FOUND));
	}

	private void validateDates(ItineraryRequest request) {
		validateSupportedDate(request.startDate());
		validateSupportedDate(request.endDate());
		if (request.endDate().isBefore(request.startDate())) {
			throw badRequest("Ngày về không được trước ngày đi");
		}
	}

	private void validateSupportedDate(LocalDate date) {
		if (date.getYear() < 1000 || date.getYear() > 9999) {
			throw badRequest("Ngày không hợp lệ");
		}
	}

	private void validateVisitDate(Itinerary itinerary, LocalDate date) {
		if (date.isBefore(itinerary.getStartDate()) || date.isAfter(itinerary.getEndDate())) {
			throw badRequest("Ngày tham quan phải nằm trong thời gian chuyến đi");
		}
	}

	private ItineraryDetail saveDetail(Itinerary itinerary) {
		itinerary.setUpdatedAt(LocalDateTime.now());
		itineraryRepository.saveAndFlush(itinerary);
		return detail(itinerary);
	}

	private ItineraryDetail detail(Itinerary itinerary) {
		List<ItemResponse> items = itemRepository.findDetails(itinerary.getId()).stream()
				.map(item -> {
					Destination d = item.getDestination();
					boolean available = available(d);
					return new ItemResponse(
							item.getId(),
							d.getId(),
							available ? d.getName() : "Địa điểm hiện không còn được công bố",
							available ? d.getProvince().getName() : null,
							available ? d.getAddress() : null,
							available,
							item.getVisitDate(),
							item.getSortOrder(),
							item.getPlannedStartTime(),
							item.getPlannedDuration(),
							item.getNote());
				})
				.toList();
		return new ItineraryDetail(
				itinerary.getId(), itinerary.getName(), itinerary.getDescription(),
				itinerary.getStartDate(), itinerary.getEndDate(), itinerary.getNumberOfPeople(),
				itinerary.getStatus(), itinerary.getCreatedAt(), itinerary.getUpdatedAt(), items);
	}

	private String blankToNull(String value) {
		if (value == null || value.isBlank()) {
			return null;
		}
		return value.trim();
	}

	private BusinessException badRequest(String message) {
		return new BusinessException(ErrorCode.BAD_REQUEST, message, HttpStatus.BAD_REQUEST);
	}

	private BusinessException notFound() {
		return new BusinessException(ErrorCode.NOT_FOUND, "Không tìm thấy lịch trình", HttpStatus.NOT_FOUND);
	}
}
