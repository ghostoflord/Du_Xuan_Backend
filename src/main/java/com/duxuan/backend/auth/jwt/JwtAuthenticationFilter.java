package com.duxuan.backend.auth.jwt;

import com.duxuan.backend.auth.security.AuthUserPrincipal;
import com.duxuan.backend.user.User;
import com.duxuan.backend.user.UserRepository;
import com.duxuan.backend.user.UserStatus;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import org.springframework.http.HttpHeaders;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {

	private final JwtProperties jwtProperties;
	private final JwtService jwtService;
	private final UserRepository userRepository;

	public JwtAuthenticationFilter(
			JwtProperties jwtProperties,
			JwtService jwtService,
			UserRepository userRepository) {
		this.jwtProperties = jwtProperties;
		this.jwtService = jwtService;
		this.userRepository = userRepository;
	}

	@Override
	protected void doFilterInternal(
			HttpServletRequest request,
			HttpServletResponse response,
			FilterChain filterChain) throws ServletException, IOException {
		if (SecurityContextHolder.getContext().getAuthentication() == null) {
			String token = resolveToken(request);
			if (token != null) {
				authenticate(token);
			}
		}
		filterChain.doFilter(request, response);
	}

	private void authenticate(String token) {
		try {
			Long userId = jwtService.parseUserId(token);
			userRepository.findWithRolesById(userId)
					.filter(user -> user.getStatus() == UserStatus.ACTIVE)
					.ifPresent(this::setAuthentication);
		} catch (Exception ignored) {
			SecurityContextHolder.clearContext();
		}
	}

	private void setAuthentication(User user) {
		AuthUserPrincipal principal = new AuthUserPrincipal(user);
		UsernamePasswordAuthenticationToken authentication =
				new UsernamePasswordAuthenticationToken(principal, null, principal.getAuthorities());
		SecurityContextHolder.getContext().setAuthentication(authentication);
	}

	private String resolveToken(HttpServletRequest request) {
		String header = request.getHeader(HttpHeaders.AUTHORIZATION);
		if (header != null && header.startsWith("Bearer ")) {
			return header.substring(7);
		}
		Cookie[] cookies = request.getCookies();
		if (cookies == null) {
			return null;
		}
		for (Cookie cookie : cookies) {
			if (jwtProperties.getCookieName().equals(cookie.getName()) && cookie.getValue() != null
					&& !cookie.getValue().isBlank()) {
				return cookie.getValue();
			}
		}
		return null;
	}
}
