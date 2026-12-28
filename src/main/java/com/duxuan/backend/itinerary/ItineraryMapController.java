package com.duxuan.backend.itinerary;

import com.duxuan.backend.auth.security.AuthUserPrincipal;
import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.destination.Destination;
import com.duxuan.backend.destination.DestinationStatus;
import com.duxuan.backend.province.ProvinceStatus;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/itineraries/{id}/map")
public class ItineraryMapController {

	public record MapPoint(
			Long itemId,
			Long destinationId,
			String destinationName,
			boolean available,
			LocalDate visitDate,
			Integer sortOrder,
			BigDecimal latitude,
			BigDecimal longitude) {
	}

	private final ItineraryRepository itineraryRepository;
	private final ItineraryItemRepository itemRepository;

	public ItineraryMapController(ItineraryRepository itineraryRepository, ItineraryItemRepository itemRepository) {
		this.itineraryRepository = itineraryRepository;
		this.itemRepository = itemRepository;
	}

	@GetMapping
	@Transactional(readOnly = true)
	public ApiResponse<List<MapPoint>> get(
			@AuthenticationPrincipal AuthUserPrincipal user, @PathVariable Long id) {
		itineraryRepository.findByIdAndUser_Id(id, user.getId())
				.orElseThrow(() -> new BusinessException(
						ErrorCode.NOT_FOUND, "Không tìm thấy lịch trình", HttpStatus.NOT_FOUND));
		return ApiResponse.ok(itemRepository.findDetails(id).stream().map(item -> {
			Destination d = item.getDestination();
			boolean available = d.getStatus() == DestinationStatus.PUBLISHED
					&& d.getProvince().getStatus() == ProvinceStatus.ACTIVE;
			boolean valid = available && d.getLatitude() != null && d.getLongitude() != null
					&& d.getLatitude().abs().compareTo(BigDecimal.valueOf(90)) <= 0
					&& d.getLongitude().abs().compareTo(BigDecimal.valueOf(180)) <= 0;
			return new MapPoint(
					item.getId(),
					d.getId(),
					available ? d.getName() : "Địa điểm hiện không còn được công bố",
					available,
					item.getVisitDate(),
					item.getSortOrder(),
					valid ? d.getLatitude() : null,
					valid ? d.getLongitude() : null);
		}).toList());
	}
}
