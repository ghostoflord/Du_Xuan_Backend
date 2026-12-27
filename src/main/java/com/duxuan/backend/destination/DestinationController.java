package com.duxuan.backend.destination;

import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.destination.dto.DestinationDetailResponse;
import com.duxuan.backend.destination.dto.DestinationSummaryResponse;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/destinations")
public class DestinationController {

	private final DestinationService destinationService;

	public DestinationController(DestinationService destinationService) {
		this.destinationService = destinationService;
	}

	@GetMapping
	public ApiResponse<PageResponse<DestinationSummaryResponse>> list(
			@RequestParam(required = false) String q,
			@RequestParam(required = false) Long provinceId,
			@RequestParam(required = false) Long categoryId,
			@RequestParam(defaultValue = "1") int page,
			@RequestParam(defaultValue = "12") int size) {
		return ApiResponse.ok(destinationService.listPublic(q, provinceId, categoryId, page, size));
	}

	@GetMapping("/{id}")
	public ApiResponse<DestinationDetailResponse> detail(@PathVariable Long id) {
		return ApiResponse.ok(destinationService.getPublic(id));
	}
}
