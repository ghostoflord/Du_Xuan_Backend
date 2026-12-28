package com.duxuan.backend.festival;

import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.festival.dto.FestivalDetailResponse;
import com.duxuan.backend.festival.dto.FestivalRequest;
import com.duxuan.backend.festival.dto.FestivalSummaryResponse;
import com.duxuan.backend.festival.dto.UpdateFestivalStatusRequest;
import jakarta.validation.Valid;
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
@RequestMapping("/api/admin/festivals")
public class AdminFestivalController {

	private final FestivalService festivalService;

	public AdminFestivalController(FestivalService festivalService) {
		this.festivalService = festivalService;
	}

	@GetMapping
	public ApiResponse<PageResponse<FestivalSummaryResponse>> list(
			@RequestParam(required = false) String q,
			@RequestParam(required = false) FestivalStatus status,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "10") int size) {
		return ApiResponse.ok(festivalService.listAdmin(q, status, page, size));
	}

	@GetMapping("/{id}")
	public ApiResponse<FestivalDetailResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(festivalService.getAdmin(id));
	}

	@PostMapping
	public ApiResponse<FestivalDetailResponse> create(@Valid @RequestBody FestivalRequest request) {
		return ApiResponse.ok("Tạo lễ hội thành công", festivalService.create(request));
	}

	@PutMapping("/{id}")
	public ApiResponse<FestivalDetailResponse> update(
			@PathVariable Long id,
			@Valid @RequestBody FestivalRequest request) {
		return ApiResponse.ok("Cập nhật lễ hội thành công", festivalService.update(id, request));
	}

	@PatchMapping("/{id}/status")
	public ApiResponse<FestivalDetailResponse> updateStatus(
			@PathVariable Long id,
			@Valid @RequestBody UpdateFestivalStatusRequest request) {
		return ApiResponse.ok("Cập nhật trạng thái lễ hội thành công", festivalService.updateStatus(id, request));
	}

	@PostMapping("/{id}/image")
	public ApiResponse<FestivalDetailResponse> uploadImage(
			@PathVariable Long id,
			@RequestPart("file") MultipartFile file) {
		return ApiResponse.ok("Tải ảnh lễ hội thành công", festivalService.uploadImage(id, file));
	}
}
