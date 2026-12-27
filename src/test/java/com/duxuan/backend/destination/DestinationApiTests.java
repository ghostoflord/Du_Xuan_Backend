package com.duxuan.backend.destination;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.multipart;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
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
class DestinationApiTests {

	@Autowired
	private MockMvc mockMvc;

	@Test
	void publicListReturnsPublishedDestinations() throws Exception {
		mockMvc.perform(get("/api/destinations"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.items").isArray());
	}

	@Test
	void anonymousCannotAccessAdminDestinations() throws Exception {
		mockMvc.perform(get("/api/admin/destinations"))
				.andExpect(status().isUnauthorized());
	}

	@Test
	void userCannotCreateDestination() throws Exception {
		String email = "dest-" + UUID.randomUUID() + "@duxuan.vn";
		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"User dest","email":"%s","password":"User@123456"}
								""".formatted(email)))
				.andExpect(status().isOk());
		Cookie session = login(email, "User@123456");

		mockMvc.perform(post("/api/admin/destinations")
						.cookie(session)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"provinceId":1,"name":"Điểm thử","slug":"diem-thu"}
								"""))
				.andExpect(status().isForbidden());

		mockMvc.perform(get("/api/admin/destinations").cookie(session))
				.andExpect(status().isForbidden());
	}

	@Test
	void adminCreatesDraftHiddenFromPublicUntilPublished() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		Number provinceId = firstProvinceId();
		String slug = "dd-" + UUID.randomUUID().toString().substring(0, 8);

		MvcResult created = mockMvc.perform(post("/api/admin/destinations")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"provinceId":%d,"name":"Địa điểm kiểm thử","slug":"%s","address":"Hà Nội"}
								""".formatted(provinceId.longValue(), slug)))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.status").value("DRAFT"))
				.andReturn();

		Number id = com.jayway.jsonpath.JsonPath.read(created.getResponse().getContentAsString(), "$.data.id");

		mockMvc.perform(get("/api/destinations/" + id.longValue()))
				.andExpect(status().isNotFound());

		mockMvc.perform(post("/api/admin/destinations")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"provinceId":%d,"name":"Trùng slug","slug":"%s"}
								""".formatted(provinceId.longValue(), slug)))
				.andExpect(status().isConflict());

		mockMvc.perform(patch("/api/admin/destinations/" + id.longValue() + "/status")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"status":"PUBLISHED"}
								"""))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.status").value("PUBLISHED"));

		mockMvc.perform(get("/api/destinations/" + id.longValue()))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.slug").value(slug));

		hide(admin, id.longValue());
	}

	@Test
	void adminRejectsInvalidSlugTicketAndCoordinates() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		Number provinceId = firstProvinceId();

		mockMvc.perform(post("/api/admin/destinations")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"provinceId":%d,"name":"Slug sai","slug":"Slug Sai"}
								""".formatted(provinceId.longValue())))
				.andExpect(status().isBadRequest());

		mockMvc.perform(post("/api/admin/destinations")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"provinceId":%d,"name":"Giá âm","slug":"gia-am-%s","ticketPrice":-1}
								""".formatted(provinceId.longValue(), UUID.randomUUID().toString().substring(0, 8))))
				.andExpect(status().isBadRequest());

		mockMvc.perform(post("/api/admin/destinations")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"provinceId":%d,"name":"Thiếu kinh độ","slug":"thieu-kd-%s","latitude":21.0}
								""".formatted(provinceId.longValue(), UUID.randomUUID().toString().substring(0, 8))))
				.andExpect(status().isBadRequest());
	}

	@Test
	void adminCanUpdateUploadImageAndHideFromPublic() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		Number provinceId = firstProvinceId();
		String slug = "img-" + UUID.randomUUID().toString().substring(0, 8);

		MvcResult created = mockMvc.perform(post("/api/admin/destinations")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"provinceId":%d,"name":"Điểm ảnh","slug":"%s","categoryIds":[]}
								""".formatted(provinceId.longValue(), slug)))
				.andExpect(status().isOk())
				.andReturn();
		Number id = com.jayway.jsonpath.JsonPath.read(created.getResponse().getContentAsString(), "$.data.id");

		mockMvc.perform(put("/api/admin/destinations/" + id.longValue())
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"provinceId":%d,"name":"Điểm ảnh đã sửa","slug":"%s","address":"Hà Nội","latitude":21.0285,"longitude":105.8542}
								""".formatted(provinceId.longValue(), slug)))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.name").value("Điểm ảnh đã sửa"));

		MockMultipartFile file = new MockMultipartFile(
				"file",
				"thumb.png",
				"image/png",
				pngBytes());
		MvcResult uploaded = mockMvc.perform(multipart("/api/admin/destinations/" + id.longValue() + "/images")
						.file(file)
						.cookie(admin))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.thumbnail").value(true))
				.andReturn();
		Number imageId = com.jayway.jsonpath.JsonPath.read(uploaded.getResponse().getContentAsString(), "$.data.id");
		String imageUrl = com.jayway.jsonpath.JsonPath.read(uploaded.getResponse().getContentAsString(), "$.data.imageUrl");

		mockMvc.perform(get(imageUrl))
				.andExpect(status().isOk());

		mockMvc.perform(patch("/api/admin/destinations/" + id.longValue() + "/status")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"status":"PUBLISHED"}
								"""))
				.andExpect(status().isOk());

		mockMvc.perform(get("/api/destinations/" + id.longValue()))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.images.length()").value(1))
				.andExpect(jsonPath("$.data.images[0].imageUrl").value(imageUrl));

		mockMvc.perform(get("/api/destinations").param("q", "Điểm ảnh đã sửa"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.items[0].thumbnailUrl").value(imageUrl));

		mockMvc.perform(delete("/api/admin/destinations/" + id.longValue() + "/images/" + imageId.longValue())
						.cookie(admin))
				.andExpect(status().isOk());

		mockMvc.perform(patch("/api/admin/destinations/" + id.longValue() + "/status")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"status":"INACTIVE"}
								"""))
				.andExpect(status().isOk());

		mockMvc.perform(get("/api/destinations/" + id.longValue()))
				.andExpect(status().isNotFound());
	}

	@Test
	void cannotDeleteCategoryUsedByDestination() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		MvcResult categories = mockMvc.perform(get("/api/categories"))
				.andExpect(status().isOk())
				.andReturn();
		java.util.List<Number> categoryIds = com.jayway.jsonpath.JsonPath.read(
				categories.getResponse().getContentAsString(),
				"$.data[?(@.slug=='check-in')].id");
		Number categoryId = categoryIds.getFirst();

		mockMvc.perform(delete("/api/admin/categories/" + categoryId.longValue()).cookie(admin))
				.andExpect(status().isConflict());
	}

	private Number firstProvinceId() throws Exception {
		MvcResult provinces = mockMvc.perform(get("/api/provinces"))
				.andExpect(status().isOk())
				.andReturn();
		return com.jayway.jsonpath.JsonPath.read(provinces.getResponse().getContentAsString(), "$.data[0].id");
	}

	private void hide(Cookie admin, long id) throws Exception {
		mockMvc.perform(patch("/api/admin/destinations/" + id + "/status")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"status":"INACTIVE"}
								"""))
				.andExpect(status().isOk());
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

	private byte[] pngBytes() {
		return java.util.Base64.getDecoder()
				.decode("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==");
	}
}
