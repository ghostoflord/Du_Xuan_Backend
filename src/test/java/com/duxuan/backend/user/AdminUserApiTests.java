package com.duxuan.backend.user;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.multipart;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import jakarta.servlet.http.Cookie;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

@SpringBootTest
@AutoConfigureMockMvc
class AdminUserApiTests {

	@Autowired
	private MockMvc mockMvc;

	@Test
	void adminCanCreateUserAndUploadAvatar() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		String email = "created-" + UUID.randomUUID() + "@duxuan.vn";

		MvcResult created = mockMvc.perform(post("/api/admin/users")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"Người dùng mới","email":"%s","password":"User@123456","phone":"0900000000","role":"USER"}
								""".formatted(email)))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.email").value(email))
				.andExpect(jsonPath("$.data.passwordHash").doesNotExist())
				.andExpect(jsonPath("$.data.roles[0]").value("USER"))
				.andReturn();

		Number idValue = com.jayway.jsonpath.JsonPath.read(created.getResponse().getContentAsString(), "$.data.id");
		long id = idValue.longValue();

		MockMultipartFile file = new MockMultipartFile(
				"file",
				"avatar.png",
				"image/png",
				new byte[] {(byte) 0x89, 0x50, 0x4E, 0x47});

		mockMvc.perform(multipart("/api/admin/users/" + id + "/avatar")
						.file(file)
						.cookie(admin))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.avatarUrl").value(org.hamcrest.Matchers.startsWith("/uploads/avatars/")));

		mockMvc.perform(get("/api/admin/users/" + id).cookie(admin))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.avatarUrl").value(org.hamcrest.Matchers.startsWith("/uploads/avatars/")));
	}

	@Test
	void duplicateEmailReturnsConflict() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		mockMvc.perform(post("/api/admin/users")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"Trùng email","email":"admin@duxuan.vn","password":"User@123456"}
								"""))
				.andExpect(status().isConflict())
				.andExpect(jsonPath("$.error.code").value("CONFLICT"));
	}

	@Test
	void userCannotCreateAdminUser() throws Exception {
		String email = "plain-create-" + UUID.randomUUID() + "@duxuan.vn";
		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"User thường","email":"%s","password":"User@123456"}
								""".formatted(email)))
				.andExpect(status().isOk());

		Cookie session = login(email, "User@123456");
		mockMvc.perform(post("/api/admin/users")
						.cookie(session)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"Không được tạo","email":"other-%s@duxuan.vn","password":"User@123456"}
								""".formatted(UUID.randomUUID())))
				.andExpect(status().isForbidden())
				.andExpect(jsonPath("$.error.code").value("FORBIDDEN"));
	}

	private Cookie login(String email, String password) throws Exception {
		MvcResult result = mockMvc.perform(post("/api/auth/login")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"email":"%s","password":"%s"}
								""".formatted(email, password)))
				.andExpect(status().isOk())
				.andReturn();
		return result.getResponse().getCookie("duxuan_access_token");
	}
}
