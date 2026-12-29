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

	@ExceptionHandler(org.springframework.web.multipart.MaxUploadSizeExceededException.class)
	public ResponseEntity<ApiResponse<Void>> handleMaxUploadSize(Exception ex) {
		String message = "Ảnh tối đa 5MB";
		ApiError error = ApiError.builder()
				.code(ErrorCode.BAD_REQUEST)
				.details(List.of(message))
				.build();
		return ResponseEntity.status(HttpStatus.PAYLOAD_TOO_LARGE)
				.body(ApiResponse.fail(message, error));
	}

	@ExceptionHandler({
			org.springframework.web.servlet.resource.NoResourceFoundException.class,
			org.springframework.web.servlet.NoHandlerFoundException.class})
	public ResponseEntity<ApiResponse<Void>> handleNoResource(Exception ex) {
		String message = "Không tìm thấy tài nguyên";
		ApiError error = ApiError.builder()
				.code(ErrorCode.NOT_FOUND)
				.details(List.of(message))
				.build();
		return ResponseEntity.status(HttpStatus.NOT_FOUND)
				.body(ApiResponse.fail(message, error));
	}

	@ExceptionHandler(org.springframework.web.HttpRequestMethodNotSupportedException.class)
	public ResponseEntity<ApiResponse<Void>> handleMethodNotSupported(
			org.springframework.web.HttpRequestMethodNotSupportedException ex) {
		return ResponseEntity.status(HttpStatus.METHOD_NOT_ALLOWED)
				.headers(ex.getHeaders())
				.body(failure(ErrorCode.BAD_REQUEST, "Phương thức không được hỗ trợ cho tài nguyên này"));
	}

	@ExceptionHandler(org.springframework.web.HttpMediaTypeNotSupportedException.class)
	public ResponseEntity<ApiResponse<Void>> handleMediaType(Exception ex) {
		return ResponseEntity.status(HttpStatus.UNSUPPORTED_MEDIA_TYPE)
				.body(failure(ErrorCode.BAD_REQUEST, "Định dạng dữ liệu gửi lên không được hỗ trợ"));
	}

	@ExceptionHandler({
			org.springframework.web.bind.MissingServletRequestParameterException.class,
			org.springframework.web.multipart.support.MissingServletRequestPartException.class,
			org.springframework.web.multipart.MultipartException.class,
			org.springframework.web.method.annotation.HandlerMethodValidationException.class})
	public ResponseEntity<ApiResponse<Void>> handleMissingInput(Exception ex) {
		return ResponseEntity.badRequest()
				.body(failure(ErrorCode.BAD_REQUEST, "Dữ liệu gửi lên thiếu hoặc không hợp lệ"));
	}

	@ExceptionHandler(org.springframework.dao.DataIntegrityViolationException.class)
	public ResponseEntity<ApiResponse<Void>> handleIntegrity(
			org.springframework.dao.DataIntegrityViolationException ex) {
		log.warn("Data integrity violation: {}", ex.getClass().getSimpleName());
		return ResponseEntity.status(HttpStatus.CONFLICT)
				.body(failure(ErrorCode.CONFLICT, "Dữ liệu bị trùng hoặc đang được dữ liệu khác sử dụng"));
	}

	@ExceptionHandler({
			org.springframework.dao.PessimisticLockingFailureException.class,
			org.springframework.dao.OptimisticLockingFailureException.class})
	public ResponseEntity<ApiResponse<Void>> handleConcurrentUpdate(Exception ex) {
		return ResponseEntity.status(HttpStatus.CONFLICT)
				.body(failure(ErrorCode.CONFLICT, "Dữ liệu đang được cập nhật. Vui lòng thử lại"));
	}

	@ExceptionHandler(org.springframework.security.access.AccessDeniedException.class)
	public ResponseEntity<ApiResponse<Void>> handleAccessDenied(Exception ex) {
		return ResponseEntity.status(HttpStatus.FORBIDDEN)
				.body(failure(ErrorCode.FORBIDDEN, "Bạn không có quyền thực hiện thao tác này"));
	}

	private ApiResponse<Void> failure(String code, String message) {
		return ApiResponse.fail(message, ApiError.builder().code(code).details(List.of(message)).build());
	}

	@ExceptionHandler(Exception.class)
	public ResponseEntity<ApiResponse<Void>> handleUnknown(Exception ex) {
		if (ex instanceof org.springframework.web.ErrorResponse response) {
			int status = response.getStatusCode().value();
			String message = status == 404 ? "Không tìm thấy tài nguyên" : "Yêu cầu không hợp lệ";
			if (status >= 500) {
				log.error("Request failed", ex);
				message = "Đã xảy ra lỗi hệ thống";
			}
			String code = status == 404 ? ErrorCode.NOT_FOUND
					: status >= 500 ? ErrorCode.INTERNAL_ERROR : ErrorCode.BAD_REQUEST;
			return ResponseEntity.status(status).body(failure(code, message));
		}
		log.error("Unhandled exception", ex);
		ApiError error = ApiError.builder()
				.code(ErrorCode.INTERNAL_ERROR)
				.details(List.of("Đã xảy ra lỗi hệ thống"))
				.build();
		return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
				.body(ApiResponse.fail("Đã xảy ra lỗi hệ thống", error));
	}
}
