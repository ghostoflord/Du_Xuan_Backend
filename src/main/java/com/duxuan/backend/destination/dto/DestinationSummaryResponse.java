package com.duxuan.backend.destination.dto;

import com.duxuan.backend.destination.Destination;
import com.duxuan.backend.destination.DestinationImage;
import com.duxuan.backend.destination.DestinationStatus;
import java.math.BigDecimal;
import java.util.List;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class DestinationSummaryResponse {

	private final Long id;
	private final String name;
	private final String slug;
	private final String address;
	private final Long provinceId;
	private final String provinceName;
	private final List<String> categoryNames;
	private final String thumbnailUrl;
	private final BigDecimal ticketPrice;
	private final DestinationStatus status;

	public static DestinationSummaryResponse from(Destination destination) {
		return DestinationSummaryResponse.builder()
				.id(destination.getId())
				.name(destination.getName())
				.slug(destination.getSlug())
				.address(destination.getAddress())
				.provinceId(destination.getProvince().getId())
				.provinceName(destination.getProvince().getName())
				.categoryNames(destination.getCategories().stream().map(category -> category.getName()).sorted().toList())
				.thumbnailUrl(thumbnailUrl(destination))
				.ticketPrice(destination.getTicketPrice())
				.status(destination.getStatus())
				.build();
	}

	private static String thumbnailUrl(Destination destination) {
		return destination.getImages().stream()
				.filter(DestinationImage::isThumbnail)
				.map(DestinationImage::getImageUrl)
				.findFirst()
				.orElseGet(() -> destination.getImages().stream()
						.map(DestinationImage::getImageUrl)
						.findFirst()
						.orElse(null));
	}
}
