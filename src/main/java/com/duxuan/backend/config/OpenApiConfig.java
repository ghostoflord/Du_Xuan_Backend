package com.duxuan.backend.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

	@Bean
	public OpenAPI duXuanOpenApi() {
		return new OpenAPI()
				.info(new Info()
						.title("Du Xuân API")
						.version("v0")
						.description("REST API nền tảng Du Xuân. JWT sẽ được bổ sung ở Giai đoạn 1."));
	}
}
