package com.duxuan.backend.festival.dto;

import com.duxuan.backend.festival.FestivalStatus;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateFestivalStatusRequest {

	@NotNull(message = "Trạng thái không được để trống")
	private FestivalStatus status;
}
