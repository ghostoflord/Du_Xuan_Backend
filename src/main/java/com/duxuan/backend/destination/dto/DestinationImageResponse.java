package com.duxuan.backend.destination.dto;

import com.duxuan.backend.destination.DestinationImage;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class DestinationImageResponse {

	private final Long id;
	private final String imageUrl;
	private final String caption;
	private final boolean thumbnail;
	private final int displayOrder;

	public static DestinationImageResponse from(DestinationImage image) {
		return DestinationImageResponse.builder()
				.id(image.getId())
				.imageUrl(image.getImageUrl())
				.caption(image.getCaption())
				.thumbnail(image.isThumbnail())
				.displayOrder(image.getDisplayOrder())
				.build();
	}
}
