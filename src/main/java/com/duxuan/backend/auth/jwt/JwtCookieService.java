package com.duxuan.backend.auth.jwt;

import jakarta.servlet.http.HttpServletResponse;
import java.time.Duration;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseCookie;
import org.springframework.stereotype.Service;

@Service
public class JwtCookieService {

	private final JwtProperties jwtProperties;

	public JwtCookieService(JwtProperties jwtProperties) {
		this.jwtProperties = jwtProperties;
	}

	public void writeAccessToken(HttpServletResponse response, String token) {
		response.addHeader(HttpHeaders.SET_COOKIE, buildCookie(token, Duration.ofMillis(jwtProperties.getExpirationMs())).toString());
	}

	public void clearAccessToken(HttpServletResponse response) {
		response.addHeader(HttpHeaders.SET_COOKIE, buildCookie("", Duration.ZERO).toString());
	}

	private ResponseCookie buildCookie(String value, Duration maxAge) {
		return ResponseCookie.from(jwtProperties.getCookieName(), value)
				.httpOnly(true)
				.secure(jwtProperties.isCookieSecure())
				.path("/")
				.sameSite(jwtProperties.getCookieSameSite())
				.maxAge(maxAge)
				.build();
	}
}
