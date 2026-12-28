package com.duxuan.backend.config;

import com.duxuan.backend.auth.jwt.JwtAuthenticationFilter;
import com.duxuan.backend.common.ApiError;
import com.duxuan.backend.common.ApiResponse;
import com.duxuan.backend.common.ErrorCode;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.AuthenticationEntryPoint;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.access.AccessDeniedHandler;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import tools.jackson.databind.ObjectMapper;

@Configuration
public class SecurityConfig {

	@Bean
	public SecurityFilterChain securityFilterChain(
			HttpSecurity http,
			ObjectMapper objectMapper,
			JwtAuthenticationFilter jwtAuthenticationFilter) throws Exception {
		http
				.csrf(AbstractHttpConfigurer::disable)
				.cors(Customizer.withDefaults())
				.sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
				.authorizeHttpRequests(auth -> auth
						.requestMatchers(
								"/api/health",
								"/actuator/health",
								"/actuator/health/**",
								"/actuator/info",
								"/swagger-ui.html",
								"/swagger-ui/**",
								"/v3/api-docs",
								"/v3/api-docs/**")
						.permitAll()
						.requestMatchers(HttpMethod.POST, "/api/auth/register", "/api/auth/login", "/api/auth/logout")
						.permitAll()
						.requestMatchers(HttpMethod.GET,
								"/api/provinces", "/api/provinces/**",
								"/api/categories", "/api/categories/**",
								"/api/destinations", "/api/destinations/**",
								"/api/festivals", "/api/festivals/**",
								"/uploads/**")
						.permitAll()
						.requestMatchers("/api/admin/**").hasRole("ADMIN")
						.requestMatchers("/api/itineraries", "/api/itineraries/**").hasAnyRole("USER", "ADMIN")
						.requestMatchers("/api/favorites", "/api/favorites/**").hasAnyRole("USER", "ADMIN")
						.anyRequest().authenticated())
				.exceptionHandling(handling -> handling
						.authenticationEntryPoint(authenticationEntryPoint(objectMapper))
						.accessDeniedHandler(accessDeniedHandler(objectMapper)))
				.httpBasic(AbstractHttpConfigurer::disable)
				.formLogin(AbstractHttpConfigurer::disable)
				.addFilterBefore(jwtAuthenticationFilter, UsernamePasswordAuthenticationFilter.class);

		return http.build();
	}

	@Bean
	public FilterRegistrationBean<JwtAuthenticationFilter> jwtFilterRegistration(JwtAuthenticationFilter filter) {
		FilterRegistrationBean<JwtAuthenticationFilter> registration = new FilterRegistrationBean<>(filter);
		registration.setEnabled(false);
		return registration;
	}

	private AuthenticationEntryPoint authenticationEntryPoint(ObjectMapper objectMapper) {
		return (request, response, authException) -> writeError(
				objectMapper,
				response,
				HttpServletResponse.SC_UNAUTHORIZED,
				"Chưa xác thực",
				ErrorCode.UNAUTHORIZED);
	}

	private AccessDeniedHandler accessDeniedHandler(ObjectMapper objectMapper) {
		return (request, response, accessDeniedException) -> writeError(
				objectMapper,
				response,
				HttpServletResponse.SC_FORBIDDEN,
				"Không có quyền truy cập",
				ErrorCode.FORBIDDEN);
	}

	private void writeError(
			ObjectMapper objectMapper,
			HttpServletResponse response,
			int status,
			String message,
			String code) throws java.io.IOException {
		response.setStatus(status);
		response.setContentType(MediaType.APPLICATION_JSON_VALUE);
		ApiError error = ApiError.builder()
				.code(code)
				.details(List.of(message))
				.build();
		objectMapper.writeValue(response.getOutputStream(), ApiResponse.fail(message, error));
	}
}
