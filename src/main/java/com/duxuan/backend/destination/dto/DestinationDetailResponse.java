package com.duxuan.backend.destination.dto;

import com.duxuan.backend.category.dto.CategoryResponse;
import com.duxuan.backend.destination.Destination;
import com.duxuan.backend.destination.DestinationStatus;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class DestinationDetailResponse {

	private final Long id;
	private final Long provinceId;
	private final String provinceName;
	private final String name;
	private final String slug;
	private final String address;
	private final String description;
	private final BigDecimal latitude;
	private final BigDecimal longitude;
	private final String openingHours;
	private final BigDecimal ticketPrice;
	private final DestinationStatus status;
	private final List<CategoryResponse> categories;
	private final List<DestinationImageResponse> images;
	private final LocalDateTime createdAt;
	private final LocalDateTime updatedAt;

	public static DestinationDetailResponse from(Destination destination) {
		return DestinationDetailResponse.builder()
				.id(destination.getId())
				.provinceId(destination.getProvince().getId())
				.provinceName(destination.getProvince().getName())
				.name(destination.getName())
				.slug(destination.getSlug())
				.address(destination.getAddress())
				.description(destination.getDescription())
				.latitude(destination.getLatitude())
				.longitude(destination.getLongitude())
				.openingHours(destination.getOpeningHours())
				.ticketPrice(destination.getTicketPrice())
				.status(destination.getStatus())
				.categories(destination.getCategories().stream().map(CategoryResponse::from).toList())
				.images(destination.getImages().stream().map(DestinationImageResponse::from).toList())
				.createdAt(destination.getCreatedAt())
				.updatedAt(destination.getUpdatedAt())
				.build();
	}
}
