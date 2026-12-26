package com.duxuan.backend.province;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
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
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

@SpringBootTest
@AutoConfigureMockMvc
class ProvinceCategoryApiTests {

	@Autowired
	private MockMvc mockMvc;

	@Test
	void publicCanListCategoriesWithoutLogin() throws Exception {
		mockMvc.perform(get("/api/categories"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data").isArray());
	}

	@Test
	void userCannotCreateProvince() throws Exception {
		String email = "geo-" + UUID.randomUUID() + "@duxuan.vn";
		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"User geo","email":"%s","password":"User@123456"}
								""".formatted(email)))
				.andExpect(status().isOk());
		Cookie session = login(email, "User@123456");

		mockMvc.perform(post("/api/admin/provinces")
						.cookie(session)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"code":"XX","name":"Tỉnh thử"}
								"""))
				.andExpect(status().isForbidden());
	}

	@Test
	void adminCreatesProvinceAndDuplicateCodeConflicts() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		String code = "T" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

		MvcResult created = mockMvc.perform(post("/api/admin/provinces")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"code":"%s","name":"Tỉnh kiểm thử","description":"Dữ liệu test"}
								""".formatted(code)))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.code").value(code))
				.andExpect(jsonPath("$.data.status").value("ACTIVE"))
				.andReturn();

		mockMvc.perform(post("/api/admin/provinces")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"code":"%s","name":"Tỉnh trùng mã"}
								""".formatted(code)))
				.andExpect(status().isConflict())
				.andExpect(jsonPath("$.error.code").value("CONFLICT"));

		Number id = com.jayway.jsonpath.JsonPath.read(created.getResponse().getContentAsString(), "$.data.id");

		mockMvc.perform(get("/api/provinces/" + id.longValue()))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.code").value(code));

		mockMvc.perform(patch("/api/admin/provinces/" + id.longValue() + "/status")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"status":"INACTIVE"}
								"""))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.status").value("INACTIVE"));

		mockMvc.perform(get("/api/provinces/" + id.longValue()))
				.andExpect(status().isNotFound());
	}

	@Test
	void adminCreatesCategoryAndDuplicateSlugConflicts() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		String slug = "dm-" + UUID.randomUUID().toString().substring(0, 8);

		mockMvc.perform(post("/api/admin/categories")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"name":"Danh mục test","slug":"%s","description":"Test"}
								""".formatted(slug)))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.slug").value(slug));

		mockMvc.perform(post("/api/admin/categories")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"name":"Danh mục trùng","slug":"%s"}
								""".formatted(slug)))
				.andExpect(status().isConflict())
				.andExpect(jsonPath("$.error.code").value("CONFLICT"));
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
