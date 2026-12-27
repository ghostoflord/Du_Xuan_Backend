package com.duxuan.backend.destination;

import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.destination.dto.DestinationDetailResponse;
import com.duxuan.backend.destination.dto.DestinationImageResponse;
import com.duxuan.backend.destination.dto.DestinationRequest;
import com.duxuan.backend.destination.dto.DestinationSummaryResponse;
import com.duxuan.backend.destination.dto.UpdateDestinationImageRequest;
import com.duxuan.backend.destination.dto.UpdateDestinationStatusRequest;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/admin/destinations")
public class AdminDestinationController {

	private final DestinationService destinationService;

	public AdminDestinationController(DestinationService destinationService) {
		this.destinationService = destinationService;
	}

	@GetMapping
	public ApiResponse<PageResponse<DestinationSummaryResponse>> list(
			@RequestParam(required = false) String q,
			@RequestParam(required = false) Long provinceId,
			@RequestParam(required = false) Long categoryId,
			@RequestParam(required = false) DestinationStatus status,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "10") int size) {
		return ApiResponse.ok(destinationService.listAdmin(q, provinceId, categoryId, status, page, size));
	}

	@GetMapping("/{id}")
	public ApiResponse<DestinationDetailResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(destinationService.getAdmin(id));
	}

	@PostMapping
	public ApiResponse<DestinationDetailResponse> create(@Valid @RequestBody DestinationRequest request) {
		return ApiResponse.ok("Tạo địa điểm thành công", destinationService.create(request));
	}

	@PutMapping("/{id}")
	public ApiResponse<DestinationDetailResponse> update(
			@PathVariable Long id,
			@Valid @RequestBody DestinationRequest request) {
		return ApiResponse.ok("Cập nhật địa điểm thành công", destinationService.update(id, request));
	}

	@PatchMapping("/{id}/status")
	public ApiResponse<DestinationDetailResponse> updateStatus(
			@PathVariable Long id,
			@Valid @RequestBody UpdateDestinationStatusRequest request) {
		return ApiResponse.ok("Cập nhật trạng thái địa điểm thành công", destinationService.updateStatus(id, request));
	}

	@PostMapping("/{id}/images")
	public ApiResponse<DestinationImageResponse> addImage(
			@PathVariable Long id,
			@RequestPart("file") MultipartFile file,
			@RequestParam(required = false) String caption) {
		return ApiResponse.ok("Tải ảnh thành công", destinationService.addImage(id, file, caption));
	}

	@PatchMapping("/{id}/images/{imageId}")
	public ApiResponse<DestinationImageResponse> updateImage(
			@PathVariable Long id,
			@PathVariable Long imageId,
			@Valid @RequestBody UpdateDestinationImageRequest request) {
		return ApiResponse.ok("Cập nhật ảnh thành công", destinationService.updateImage(id, imageId, request));
	}

	@DeleteMapping("/{id}/images/{imageId}")
	public ApiResponse<Void> deleteImage(@PathVariable Long id, @PathVariable Long imageId) {
		destinationService.deleteImage(id, imageId);
		return ApiResponse.ok("Xóa ảnh thành công", null);
	}
}
