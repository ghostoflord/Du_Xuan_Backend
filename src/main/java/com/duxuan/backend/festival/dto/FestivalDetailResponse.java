package com.duxuan.backend.festival.dto;

import com.duxuan.backend.destination.DestinationStatus;
import com.duxuan.backend.festival.Festival;
import com.duxuan.backend.festival.FestivalStatus;
import com.duxuan.backend.province.ProvinceStatus;
import java.time.LocalDate;
import java.util.List;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class FestivalDetailResponse {

	private final Long id;
	private final String name;
	private final String description;
	private final LocalDate startDate;
	private final LocalDate endDate;
	private final String imageUrl;
	private final FestivalStatus status;
	private final List<FestivalDestinationResponse> destinations;

	public static FestivalDetailResponse from(Festival festival, boolean publicOnly) {
		List<FestivalDestinationResponse> destinations = festival.getDestinations().stream()
				.filter(destination -> !publicOnly
						|| (destination.getStatus() == DestinationStatus.PUBLISHED
								&& destination.getProvince().getStatus() == ProvinceStatus.ACTIVE))
				.map(FestivalDestinationResponse::from)
				.toList();
		return FestivalDetailResponse.builder()
				.id(festival.getId())
				.name(festival.getName())
				.description(festival.getDescription())
				.startDate(festival.getStartDate())
				.endDate(festival.getEndDate())
				.imageUrl(festival.getImageUrl())
				.status(festival.getStatus())
				.destinations(destinations)
				.build();
	}
}
