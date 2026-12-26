package com.duxuan.backend.auth;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.cookie;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import jakarta.servlet.http.Cookie;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

@SpringBootTest
@AutoConfigureMockMvc
class AuthApiTests {

	@Autowired
	private MockMvc mockMvc;

	@Test
	void registerLoginAndReadProfile() throws Exception {
		String email = "user-" + UUID.randomUUID() + "@duxuan.vn";
		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"Người dùng test","email":"%s","password":"User@123456"}
								""".formatted(email)))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.email").value(email))
				.andExpect(jsonPath("$.data.passwordHash").doesNotExist())
				.andExpect(cookie().exists("duxuan_access_token"));

		Cookie session = login(email, "User@123456");

		mockMvc.perform(get("/api/users/me").cookie(session))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.email").value(email))
				.andExpect(jsonPath("$.data.roles[0]").value("USER"));
	}

	@Test
	void duplicateRegisterReturnsConflict() throws Exception {
		String email = "dup-" + UUID.randomUUID() + "@duxuan.vn";
		String body = """
				{"fullName":"Trùng email","email":"%s","password":"User@123456"}
				""".formatted(email);

		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content(body))
				.andExpect(status().isOk());

		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content(body))
				.andExpect(status().isConflict())
				.andExpect(jsonPath("$.error.code").value("CONFLICT"));
	}

	@Test
	void loginWithWrongPasswordReturnsUnauthorized() throws Exception {
		mockMvc.perform(post("/api/auth/login")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"email":"admin@duxuan.vn","password":"sai-mat-khau"}
								"""))
				.andExpect(status().isUnauthorized())
				.andExpect(jsonPath("$.error.code").value("INVALID_CREDENTIALS"));
	}

	@Test
	void anonymousCannotReadProfile() throws Exception {
		mockMvc.perform(get("/api/users/me"))
				.andExpect(status().isUnauthorized())
				.andExpect(jsonPath("$.error.code").value("UNAUTHORIZED"));
	}

	@Test
	void userCannotAccessAdminUsers() throws Exception {
		String email = "plain-" + UUID.randomUUID() + "@duxuan.vn";
		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"User thường","email":"%s","password":"User@123456"}
								""".formatted(email)))
				.andExpect(status().isOk());

		Cookie session = login(email, "User@123456");
		mockMvc.perform(get("/api/admin/users").cookie(session))
				.andExpect(status().isForbidden())
				.andExpect(jsonPath("$.error.code").value("FORBIDDEN"));
	}

	@Test
	void adminCanListUsers() throws Exception {
		Cookie session = login("admin@duxuan.vn", "Admin@123456");
		mockMvc.perform(get("/api/admin/users").cookie(session))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.items").isArray());
	}

	@Test
	void updateProfileRequiresAuth() throws Exception {
		mockMvc.perform(put("/api/users/me")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"Không đăng nhập"}
								"""))
				.andExpect(status().isUnauthorized());
	}

	private Cookie login(String email, String password) throws Exception {
		MvcResult result = mockMvc.perform(post("/api/auth/login")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"email":"%s","password":"%s"}
								""".formatted(email, password)))
				.andExpect(status().isOk())
				.andExpect(cookie().exists("duxuan_access_token"))
				.andReturn();
		return result.getResponse().getCookie("duxuan_access_token");
	}
}
