package com.duxuan.backend.common;

import java.sql.Connection;
import javax.sql.DataSource;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/health")
public class HealthController {

	private final DataSource dataSource;

	public HealthController(DataSource dataSource) {
		this.dataSource = dataSource;
	}

	@GetMapping
	public ApiResponse<HealthStatus> health() {
		String database = "DOWN";
		try (Connection connection = dataSource.getConnection()) {
			if (connection.isValid(2)) {
				database = "UP";
			}
		} catch (Exception ignored) {
			database = "DOWN";
		}

		String status = "UP".equals(database) ? "UP" : "DOWN";
		return ApiResponse.ok(new HealthStatus(status, database));
	}
}
