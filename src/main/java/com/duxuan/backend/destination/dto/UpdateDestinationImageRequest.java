package com.duxuan.backend.destination.dto;

import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateDestinationImageRequest {

	@Size(max = 255, message = "Chú thích tối đa 255 ký tự")
	private String caption;

	private Boolean thumbnail;

	private Integer displayOrder;
}
