package com.duxuan.backend.festival.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class FestivalRequest {

	@NotBlank(message = "Tên lễ hội không được để trống")
	@Size(max = 200, message = "Tên lễ hội tối đa 200 ký tự")
	private String name;

	private String description;

	@NotNull(message = "Ngày bắt đầu không được để trống")
	private LocalDate startDate;

	@NotNull(message = "Ngày kết thúc không được để trống")
	private LocalDate endDate;

	private List<Long> destinationIds = new ArrayList<>();
}
