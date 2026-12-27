package com.duxuan.backend.destination.dto;

import com.duxuan.backend.destination.DestinationStatus;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateDestinationStatusRequest {

	@NotNull(message = "Trạng thái không được để trống")
	private DestinationStatus status;
}
