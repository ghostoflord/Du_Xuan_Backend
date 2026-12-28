package com.duxuan.backend.itinerary.dto;

import com.duxuan.backend.itinerary.ItineraryStatus;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

public final class ItineraryDtos {

	private ItineraryDtos() {
	}

	public record ItineraryRequest(
			@NotBlank(message = "Tên chuyến đi không được để trống")
			@Size(max = 200, message = "Tên chuyến đi tối đa 200 ký tự")
			String name,
			@Size(max = 5000, message = "Mô tả tối đa 5000 ký tự")
			String description,
			@NotNull(message = "Ngày đi không được để trống")
			LocalDate startDate,
			@NotNull(message = "Ngày về không được để trống")
			LocalDate endDate,
			@NotNull(message = "Số người không được để trống")
			@Min(value = 1, message = "Số người phải lớn hơn 0")
			@tools.jackson.databind.annotation.JsonDeserialize(using = ItineraryDeserializers.StrictInteger.class)
			Integer numberOfPeople,
			@tools.jackson.databind.annotation.JsonDeserialize(using = ItineraryDeserializers.StrictStatus.class)
			ItineraryStatus status) {
	}

	public record ItemRequest(
			@NotNull(message = "Địa điểm không được để trống")
			Long destinationId,
			@NotNull(message = "Ngày tham quan không được để trống")
			LocalDate visitDate,
			LocalTime plannedStartTime,
			@Min(value = 1, message = "Thời lượng phải lớn hơn 0 phút")
			@tools.jackson.databind.annotation.JsonDeserialize(using = ItineraryDeserializers.StrictInteger.class)
			Integer plannedDuration,
			@Size(max = 5000, message = "Ghi chú tối đa 5000 ký tự")
			String note) {
	}

	public record ReorderRequest(
			@NotNull(message = "Ngày tham quan không được để trống")
			LocalDate visitDate,
			@NotNull(message = "Danh sách thứ tự không được để trống")
			List<@NotNull Long> itemIds) {
	}

	public record ItinerarySummary(
			Long id,
			String name,
			String description,
			LocalDate startDate,
			LocalDate endDate,
			Integer numberOfPeople,
			ItineraryStatus status,
			long itemCount,
			LocalDateTime createdAt,
			LocalDateTime updatedAt) {
	}

	public record ItemResponse(
			Long id,
			Long destinationId,
			String destinationName,
			String provinceName,
			String address,
			boolean available,
			LocalDate visitDate,
			Integer sortOrder,
			LocalTime plannedStartTime,
			Integer plannedDuration,
			String note) {
	}

	public record ItineraryDetail(
			Long id,
			String name,
			String description,
			LocalDate startDate,
			LocalDate endDate,
			Integer numberOfPeople,
			ItineraryStatus status,
			LocalDateTime createdAt,
			LocalDateTime updatedAt,
			List<ItemResponse> items) {
	}
}
