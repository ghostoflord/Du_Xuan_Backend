package com.duxuan.backend.province;

import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.province.dto.ProvinceRequest;
import com.duxuan.backend.province.dto.ProvinceResponse;
import com.duxuan.backend.province.dto.UpdateProvinceStatusRequest;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/admin/provinces")
public class AdminProvinceController {

	private final ProvinceService provinceService;

	public AdminProvinceController(ProvinceService provinceService) {
		this.provinceService = provinceService;
	}

	@GetMapping
	public ApiResponse<PageResponse<ProvinceResponse>> list(
			@RequestParam(required = false) String q,
			@RequestParam(required = false) ProvinceStatus status,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "10") int size) {
		return ApiResponse.ok(provinceService.listAdmin(q, status, page, size));
	}

	@GetMapping("/{id}")
	public ApiResponse<ProvinceResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(provinceService.getAdmin(id));
	}

	@PostMapping
	public ApiResponse<ProvinceResponse> create(@Valid @RequestBody ProvinceRequest request) {
		return ApiResponse.ok("Tạo tỉnh/thành thành công", provinceService.create(request));
	}

	@PutMapping("/{id}")
	public ApiResponse<ProvinceResponse> update(
			@PathVariable Long id,
			@Valid @RequestBody ProvinceRequest request) {
		return ApiResponse.ok("Cập nhật tỉnh/thành thành công", provinceService.update(id, request));
	}

	@PatchMapping("/{id}/status")
	public ApiResponse<ProvinceResponse> updateStatus(
			@PathVariable Long id,
			@Valid @RequestBody UpdateProvinceStatusRequest request) {
		return ApiResponse.ok("Cập nhật trạng thái tỉnh/thành thành công", provinceService.updateStatus(id, request));
	}
}
