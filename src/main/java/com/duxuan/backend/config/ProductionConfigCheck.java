package com.duxuan.backend.config;

import java.nio.charset.StandardCharsets;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

@Configuration
@Profile("prod")
public class ProductionConfigCheck {

	public ProductionConfigCheck(
			@Value("${app.jwt.secret}") String secret,
			@Value("${app.seed.admin.enabled:true}") boolean seedAdmin,
			@Value("${app.seed.admin.password:}") String adminPassword,
			@Value("${app.cors.allowed-origins}") String origins) {
		if (secret == null || secret.getBytes(StandardCharsets.UTF_8).length < 32
				|| secret.startsWith("${") || secret.startsWith("CHANGE_")) {
			throw new IllegalStateException("JWT_SECRET phải có ít nhất 32 byte và là giá trị riêng cho production");
		}
		if (seedAdmin && (adminPassword == null || adminPassword.length() < 12
				|| adminPassword.getBytes(StandardCharsets.UTF_8).length > 72
				|| adminPassword.equals("Admin@123456") || adminPassword.startsWith("CHANGE_"))) {
			throw new IllegalStateException("ADMIN_PASSWORD production phải có từ 12 ký tự, tối đa 72 byte và khác mật khẩu mặc định");
		}
		if (origins == null || origins.isBlank() || origins.contains("*")) {
			throw new IllegalStateException("CORS_ALLOWED_ORIGINS phải chỉ định domain cụ thể");
		}
	}
}
