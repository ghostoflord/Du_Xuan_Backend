package com.duxuan.backend.festival;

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
class FestivalApiTests {

	@Autowired
	private MockMvc mockMvc;

	@Test
	void publicListReturnsPublishedFestivals() throws Exception {
		mockMvc.perform(get("/api/festivals"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.items").isArray());
	}

	@Test
	void anonymousCannotAccessAdminFestivals() throws Exception {
		mockMvc.perform(get("/api/admin/festivals"))
				.andExpect(status().isUnauthorized());
	}

	@Test
	void userCannotCreateFestival() throws Exception {
		String email = "fest-" + UUID.randomUUID() + "@duxuan.vn";
		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"fullName":"User fest","email":"%s","password":"User@123456"}
								""".formatted(email)))
				.andExpect(status().isOk());
		Cookie session = login(email, "User@123456");

		mockMvc.perform(post("/api/admin/festivals")
						.cookie(session)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"name":"Lễ hội thử","startDate":"2027-02-01","endDate":"2027-02-03"}
								"""))
				.andExpect(status().isForbidden());
	}

	@Test
	void adminRejectsUnknownDestination() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		mockMvc.perform(post("/api/admin/festivals")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"name":"Lễ hội địa điểm sai","startDate":"2027-02-01","endDate":"2027-02-03","destinationIds":[999999]}
								"""))
				.andExpect(status().isBadRequest());
	}

	@Test
	void adminCreatesDraftHiddenUntilPublishedAndRejectsInvalidDates() throws Exception {
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");
		String name = "Lễ hội kiểm thử " + UUID.randomUUID().toString().substring(0, 8);

		mockMvc.perform(post("/api/admin/festivals")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"name":"Sai ngày","startDate":"2027-03-10","endDate":"2027-03-01"}
								"""))
				.andExpect(status().isBadRequest());

		MvcResult created = mockMvc.perform(post("/api/admin/festivals")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"name":"%s","description":"Mô tả kiểm thử","startDate":"2027-02-01","endDate":"2027-02-03","destinationIds":[]}
								""".formatted(name)))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.status").value("DRAFT"))
				.andReturn();
		Number id = com.jayway.jsonpath.JsonPath.read(created.getResponse().getContentAsString(), "$.data.id");

		mockMvc.perform(get("/api/festivals/" + id.longValue()))
				.andExpect(status().isNotFound());

		mockMvc.perform(patch("/api/admin/festivals/" + id.longValue() + "/status")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"status":"PUBLISHED"}
								"""))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.status").value("PUBLISHED"));

		MvcResult destinations = mockMvc.perform(get("/api/destinations").param("q", "Chùa Hương"))
				.andExpect(status().isOk())
				.andReturn();
		java.util.List<Number> destinationIds = com.jayway.jsonpath.JsonPath.read(
				destinations.getResponse().getContentAsString(),
				"$.data.items[?(@.slug=='chua-huong')].id");
		Number destinationId = destinationIds.getFirst();

		mockMvc.perform(put("/api/admin/festivals/" + id.longValue())
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"name":"%s","description":"Mô tả kiểm thử","startDate":"2027-02-01","endDate":"2027-02-03","destinationIds":[%d]}
								""".formatted(name, destinationId.longValue())))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.destinations[0].slug").value("chua-huong"));

		mockMvc.perform(get("/api/festivals/" + id.longValue()))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.name").value(name))
				.andExpect(jsonPath("$.data.destinations[0].slug").value("chua-huong"));

		MockMultipartFile file = new MockMultipartFile(
				"file",
				"fest.png",
				"image/png",
				java.util.Base64.getDecoder()
						.decode("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg=="));
		mockMvc.perform(multipart("/api/admin/festivals/" + id.longValue() + "/image")
						.file(file)
						.cookie(admin))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.imageUrl").isNotEmpty());

		mockMvc.perform(patch("/api/admin/festivals/" + id.longValue() + "/status")
						.cookie(admin)
						.contentType(MediaType.APPLICATION_JSON)
						.content("""
								{"status":"CANCELLED"}
								"""))
				.andExpect(status().isOk());

		mockMvc.perform(get("/api/festivals/" + id.longValue()))
				.andExpect(status().isNotFound());
	}

	@Test
	void missingFestivalImageReturnsNotFound() throws Exception {
		mockMvc.perform(get("/uploads/festivals/missing-" + UUID.randomUUID() + ".png"))
				.andExpect(status().isNotFound())
				.andExpect(jsonPath("$.error.code").value("NOT_FOUND"));
	}

	@Test
	void oversizedUploadExceptionReturnsPayloadTooLarge() {
		var response = new com.duxuan.backend.common.GlobalExceptionHandler()
				.handleMaxUploadSize(new org.springframework.web.multipart.MaxUploadSizeExceededException(5 * 1024 * 1024));
		org.junit.jupiter.api.Assertions.assertEquals(413, response.getStatusCode().value());
		org.junit.jupiter.api.Assertions.assertEquals("Ảnh tối đa 5MB", response.getBody().getMessage());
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
