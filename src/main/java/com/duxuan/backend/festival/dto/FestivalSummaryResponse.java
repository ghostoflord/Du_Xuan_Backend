package com.duxuan.backend.festival.dto;

import com.duxuan.backend.festival.Festival;
import com.duxuan.backend.festival.FestivalStatus;
import java.time.LocalDate;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class FestivalSummaryResponse {

	private final Long id;
	private final String name;
	private final LocalDate startDate;
	private final LocalDate endDate;
	private final String imageUrl;
	private final FestivalStatus status;

	public static FestivalSummaryResponse from(Festival festival) {
		return FestivalSummaryResponse.builder()
				.id(festival.getId())
				.name(festival.getName())
				.startDate(festival.getStartDate())
				.endDate(festival.getEndDate())
				.imageUrl(festival.getImageUrl())
				.status(festival.getStatus())
				.build();
	}
}
