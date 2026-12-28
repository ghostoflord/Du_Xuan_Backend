package com.duxuan.backend.festival.dto;

import com.duxuan.backend.destination.Destination;
import com.duxuan.backend.destination.DestinationStatus;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class FestivalDestinationResponse {

	private final Long id;
	private final String name;
	private final String slug;
	private final String provinceName;
	private final DestinationStatus status;

	public static FestivalDestinationResponse from(Destination destination) {
		return FestivalDestinationResponse.builder()
				.id(destination.getId())
				.name(destination.getName())
				.slug(destination.getSlug())
				.provinceName(destination.getProvince().getName())
				.status(destination.getStatus())
				.build();
	}
}
