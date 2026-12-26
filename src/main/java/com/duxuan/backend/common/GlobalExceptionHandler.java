package com.duxuan.backend.common;

import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;

@RestControllerAdvice
public class GlobalExceptionHandler {

	private static final Logger log = LoggerFactory.getLogger(GlobalExceptionHandler.class);

	@ExceptionHandler(BusinessException.class)
	public ResponseEntity<ApiResponse<Void>> handleBusiness(BusinessException ex) {
		ApiError error = ApiError.builder()
				.code(ex.getCode())
				.details(List.of(ex.getMessage()))
				.build();
		return ResponseEntity.status(ex.getStatus())
				.body(ApiResponse.fail(ex.getMessage(), error));
	}

	@ExceptionHandler(MethodArgumentNotValidException.class)
	public ResponseEntity<ApiResponse<Void>> handleValidation(MethodArgumentNotValidException ex) {
		List<String> details = ex.getBindingResult().getFieldErrors().stream()
				.map(fieldError -> fieldError.getField() + ": " + fieldError.getDefaultMessage())
				.toList();
		ApiError error = ApiError.builder()
				.code(ErrorCode.VALIDATION_ERROR)
				.details(details)
				.build();
		return ResponseEntity.badRequest()
				.body(ApiResponse.fail("Dữ liệu không hợp lệ", error));
	}

	@ExceptionHandler({MethodArgumentTypeMismatchException.class, HttpMessageNotReadableException.class})
	public ResponseEntity<ApiResponse<Void>> handleBadRequest(Exception ex) {
		ApiError error = ApiError.builder()
				.code(ErrorCode.BAD_REQUEST)
				.details(List.of("Dữ liệu gửi lên không hợp lệ"))
				.build();
		return ResponseEntity.badRequest()
				.body(ApiResponse.fail("Dữ liệu không hợp lệ", error));
	}

	@ExceptionHandler(Exception.class)
	public ResponseEntity<ApiResponse<Void>> handleUnknown(Exception ex) {
		log.error("Unhandled exception", ex);
		ApiError error = ApiError.builder()
				.code(ErrorCode.INTERNAL_ERROR)
				.details(List.of("Đã xảy ra lỗi hệ thống"))
				.build();
		return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
				.body(ApiResponse.fail("Đã xảy ra lỗi hệ thống", error));
	}
}
