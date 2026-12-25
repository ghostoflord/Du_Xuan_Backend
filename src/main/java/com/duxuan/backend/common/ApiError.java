package com.duxuan.backend.common;

import java.util.List;
import lombok.Builder;
import lombok.Getter;

@Getter
@Builder
public class ApiError {

	private final String code;
	private final List<String> details;
}
