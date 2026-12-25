package com.duxuan.backend.common;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class ApiResponse<T> {

	private final boolean success;
	private final String message;
	private final T data;
	private final ApiError error;

	public static <T> ApiResponse<T> ok(T data) {
		return ApiResponse.<T>builder()
				.success(true)
				.message("OK")
				.data(data)
				.build();
	}

	public static <T> ApiResponse<T> ok(String message, T data) {
		return ApiResponse.<T>builder()
				.success(true)
				.message(message)
				.data(data)
				.build();
	}

	public static <T> ApiResponse<T> fail(String message, ApiError error) {
		return ApiResponse.<T>builder()
				.success(false)
				.message(message)
				.error(error)
				.build();
	}
}
