package com.duxuan.backend.destination.dto;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class DestinationRequest {

	@NotNull(message = "Tỉnh/thành không được để trống")
	private Long provinceId;

	@NotBlank(message = "Tên địa điểm không được để trống")
	@Size(max = 200, message = "Tên địa điểm tối đa 200 ký tự")
	private String name;

	@NotBlank(message = "Slug không được để trống")
	@Size(max = 220, message = "Slug tối đa 220 ký tự")
	private String slug;

	@Size(max = 500, message = "Địa chỉ tối đa 500 ký tự")
	private String address;

	private String description;

	private BigDecimal latitude;

	private BigDecimal longitude;

	@Size(max = 255, message = "Giờ hoạt động tối đa 255 ký tự")
	private String openingHours;

	@DecimalMin(value = "0.0", message = "Giá vé không được âm")
	private BigDecimal ticketPrice;

	private List<Long> categoryIds = new ArrayList<>();
}
