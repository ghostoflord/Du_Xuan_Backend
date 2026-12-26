package com.duxuan.backend.province;

import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.province.dto.ProvinceResponse;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/provinces")
public class ProvinceController {

	private final ProvinceService provinceService;

	public ProvinceController(ProvinceService provinceService) {
		this.provinceService = provinceService;
	}

	@GetMapping
	public ApiResponse<List<ProvinceResponse>> list(@RequestParam(required = false) String q) {
		return ApiResponse.ok(provinceService.listPublic(q));
	}

	@GetMapping("/{id}")
	public ApiResponse<ProvinceResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(provinceService.getPublic(id));
	}
}
