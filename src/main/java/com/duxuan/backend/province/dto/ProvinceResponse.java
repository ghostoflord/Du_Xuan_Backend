package com.duxuan.backend.province.dto;

import com.duxuan.backend.province.Province;
import com.duxuan.backend.province.ProvinceStatus;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class ProvinceResponse {

	private final Long id;
	private final String code;
	private final String name;
	private final String description;
	private final ProvinceStatus status;

	public static ProvinceResponse from(Province province) {
		return ProvinceResponse.builder()
				.id(province.getId())
				.code(province.getCode())
				.name(province.getName())
				.description(province.getDescription())
				.status(province.getStatus())
				.build();
	}
}
