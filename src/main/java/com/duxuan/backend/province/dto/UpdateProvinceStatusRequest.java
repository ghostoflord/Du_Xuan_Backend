package com.duxuan.backend.province.dto;

import com.duxuan.backend.province.ProvinceStatus;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateProvinceStatusRequest {

	@NotNull(message = "Trạng thái không được để trống")
	private ProvinceStatus status;
}
