package com.duxuan.backend.festival;

import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.festival.dto.FestivalDetailResponse;
import com.duxuan.backend.festival.dto.FestivalSummaryResponse;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/festivals")
public class FestivalController {

	private final FestivalService festivalService;

	public FestivalController(FestivalService festivalService) {
		this.festivalService = festivalService;
	}

	@GetMapping
	public ApiResponse<PageResponse<FestivalSummaryResponse>> list(
			@RequestParam(required = false) String q,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "12") int size) {
		return ApiResponse.ok(festivalService.listPublic(q, page, size));
	}

	@GetMapping("/{id}")
	public ApiResponse<FestivalDetailResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(festivalService.getPublic(id));
	}
}
