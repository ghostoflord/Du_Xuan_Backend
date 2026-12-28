package com.duxuan.backend.expense;

import static org.junit.jupiter.api.Assertions.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.jayway.jsonpath.JsonPath;
import jakarta.servlet.http.Cookie;
import java.util.*;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import tools.jackson.databind.ObjectMapper;

@SpringBootTest
@AutoConfigureMockMvc
class ExpenseFavoriteApiTests {

	@Autowired private MockMvc mockMvc;
	@Autowired private ObjectMapper mapper;
	@Autowired private JdbcTemplate jdbc;

	private final List<String> emails = new ArrayList<>();
	private final List<Long> destinations = new ArrayList<>();
	private Cookie owner;
	private Cookie other;
	private long trip;
	private long destination;

	@BeforeEach
	void setUp() throws Exception {
		owner = register();
		other = register();
		trip = id(send(post("/api/itineraries"), owner, Map.of(
				"name", "Chuyến đi chi phí", "startDate", "2027-02-10",
				"endDate", "2027-02-11", "numberOfPeople", 2))
				.andExpect(status().isOk()));
		destination = createDestination("PUBLISHED");
	}

	@AfterEach
	void cleanUp() {
		for (String email : emails) {
			List<Long> users = jdbc.queryForList("select id from users where email = ?", Long.class, email);
			for (Long user : users) {
				jdbc.update("delete from favorites where user_id = ?", user);
				jdbc.update("delete e from expenses e join itineraries i on i.id=e.itinerary_id where i.user_id=?", user);
				jdbc.update("delete x from itinerary_items x join itineraries i on i.id=x.itinerary_id where i.user_id=?", user);
				jdbc.update("delete from itineraries where user_id=?", user);
				jdbc.update("delete from user_roles where user_id=?", user);
				jdbc.update("delete from users where id=?", user);
			}
		}
		for (Long d : destinations) {
			jdbc.update("delete from destinations where id=?", d);
		}
	}

	@Test
	void expensesCrudAndSummary() throws Exception {
		String base = "/api/itineraries/" + trip + "/expenses";
		mockMvc.perform(get(base + "/summary").cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.plannedTotal").value(0))
				.andExpect(jsonPath("$.data.actualTotal").value(0));

		long first = addExpense(expense("FOOD", "PLANNED", 100000));
		addExpense(expense("FOOD", "PLANNED", 50000.5));
		addExpense(expense("TRANSPORT", "ACTUAL", 200000));
		addExpense(expense("TICKET", "ACTUAL", 0));

		mockMvc.perform(get(base + "/summary").cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.plannedTotal").value(150000.5))
				.andExpect(jsonPath("$.data.actualTotal").value(200000))
				.andExpect(jsonPath("$.data.categories[1].category").value("FOOD"))
				.andExpect(jsonPath("$.data.categories[1].planned").value(150000.5));

		mockMvc.perform(get(base).param("expenseType", "PLANNED").cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.length()").value(2));
		mockMvc.perform(get(base + "/summary").param("expenseType", "ACTUAL")
						.param("category", "TRANSPORT").cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.filteredTotal").value(200000));

		send(put(base + "/" + first), owner, expense("HOTEL", "ACTUAL", 300000))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.category").value("HOTEL"));
		mockMvc.perform(delete(base + "/" + first).cookie(owner)).andExpect(status().isOk());
		mockMvc.perform(get(base + "/" + first).cookie(owner)).andExpect(status().isNotFound());

		mockMvc.perform(delete("/api/itineraries/" + trip).cookie(owner)).andExpect(status().isOk());
		assertEquals(0, jdbc.queryForObject(
				"select count(*) from expenses where itinerary_id=?", Integer.class, trip));
	}

	@Test
	void rejectsInvalidExpensesAndOtherUsers() throws Exception {
		String base = "/api/itineraries/" + trip + "/expenses";
		for (Map<String, Object> change : List.<Map<String, Object>>of(
				Map.of("amount", -1),
				Map.of("amount", 1.234),
				Map.of("amount", 10000000000L),
				Map.of("category", "BAD"),
				Map.of("expenseType", "BAD"),
				Map.of("name", " "),
				Map.of("expenseDate", "2027-02-30"))) {
			Map<String, Object> body = expense("FOOD", "PLANNED", 10);
			body.putAll(change);
			send(post(base), owner, body).andExpect(status().isBadRequest());
		}
		Map<String, Object> missing = expense("FOOD", "PLANNED", 10);
		missing.remove("amount");
		send(post(base), owner, missing).andExpect(status().isBadRequest());

		long expenseId = addExpense(expense("FOOD", "PLANNED", 10));
		mockMvc.perform(get(base)).andExpect(status().isUnauthorized());
		for (String path : List.of(base, base + "/summary", base + "/" + expenseId,
				"/api/itineraries/" + trip + "/map")) {
			mockMvc.perform(get(path).cookie(other)).andExpect(status().isNotFound());
		}
		send(post(base), other, expense("FOOD", "PLANNED", 10)).andExpect(status().isNotFound());
		send(put(base + "/" + expenseId), other, expense("FOOD", "PLANNED", 20)).andExpect(status().isNotFound());
		mockMvc.perform(delete(base + "/" + expenseId).cookie(other)).andExpect(status().isNotFound());
		mockMvc.perform(get(base).param("expenseType", "BAD").cookie(owner)).andExpect(status().isBadRequest());

		long second = id(send(post("/api/itineraries"), owner, Map.of(
				"name", "Chuyến khác", "startDate", "2027-02-10",
				"endDate", "2027-02-10", "numberOfPeople", 1)));
		mockMvc.perform(delete("/api/itineraries/" + second + "/expenses/" + expenseId).cookie(owner))
				.andExpect(status().isNotFound());
	}

	@Test
	void favoritesArePrivateAndHideUnpublishedContent() throws Exception {
		mockMvc.perform(get("/api/favorites")).andExpect(status().isUnauthorized());
		mockMvc.perform(post("/api/favorites/" + destination)).andExpect(status().isUnauthorized());

		for (int i = 0; i < 2; i++) {
			mockMvc.perform(post("/api/favorites/" + destination).cookie(owner)).andExpect(status().isOk());
		}
		mockMvc.perform(get("/api/favorites").cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.totalItems").value(1))
				.andExpect(jsonPath("$.data.items[0].destination.id").value(destination));

		mockMvc.perform(get("/api/favorites").cookie(other))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.totalItems").value(0));
		mockMvc.perform(delete("/api/favorites/" + destination).cookie(other)).andExpect(status().isOk());
		mockMvc.perform(get("/api/favorites/ids").cookie(owner))
				.andExpect(jsonPath("$.data.length()").value(1));

		long draft = createDestination("DRAFT");
		mockMvc.perform(post("/api/favorites/" + draft).cookie(owner)).andExpect(status().isBadRequest());

		jdbc.update("update destinations set status='INACTIVE' where id=?", destination);
		mockMvc.perform(get("/api/favorites").cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.items[0].available").value(false))
				.andExpect(jsonPath("$.data.items[0].destination").doesNotExist());

		mockMvc.perform(delete("/api/favorites/" + destination).cookie(owner)).andExpect(status().isOk());
		mockMvc.perform(get("/api/favorites/ids").cookie(owner))
				.andExpect(jsonPath("$.data.length()").value(0));
	}

	@Test
	void mapReturnsOnlyAvailableValidCoordinates() throws Exception {
		long missing = createDestination("PUBLISHED");
		long hidden = createDestination("PUBLISHED");
		jdbc.update("update destinations set latitude=null, longitude=null where id=?", missing);
		for (long d : List.of(destination, missing, hidden)) {
			send(post("/api/itineraries/" + trip + "/items"), owner,
					Map.of("destinationId", d, "visitDate", "2027-02-10"))
					.andExpect(status().isOk());
		}
		jdbc.update("update destinations set status='INACTIVE' where id=?", hidden);

		mockMvc.perform(get("/api/itineraries/" + trip + "/map").cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.length()").value(3))
				.andExpect(jsonPath("$.data[0].latitude").value(21.03))
				.andExpect(jsonPath("$.data[0].longitude").value(105.85))
				.andExpect(jsonPath("$.data[1].latitude").doesNotExist())
				.andExpect(jsonPath("$.data[2].available").value(false))
				.andExpect(jsonPath("$.data[2].latitude").doesNotExist());
	}

	private long createDestination(String status) {
		Long province = jdbc.queryForObject(
				"select id from provinces where status='ACTIVE' order by id limit 1", Long.class);
		String slug = "phase6-" + UUID.randomUUID();
		jdbc.update("""
				insert into destinations (province_id, name, slug, latitude, longitude, status, created_at, updated_at)
				values (?, 'Địa điểm kiểm thử giai đoạn 6', ?, 21.03, 105.85, ?, now(), now())
				""", province, slug, status);
		Long id = jdbc.queryForObject("select id from destinations where slug=?", Long.class, slug);
		destinations.add(id);
		return id;
	}

	private Map<String, Object> expense(String category, String type, Number amount) {
		Map<String, Object> body = new HashMap<>();
		body.put("name", "Khoản chi");
		body.put("category", category);
		body.put("amount", amount);
		body.put("expenseDate", "2027-02-10");
		body.put("expenseType", type);
		return body;
	}

	private long addExpense(Map<String, Object> body) throws Exception {
		return id(send(post("/api/itineraries/" + trip + "/expenses"), owner, body)
				.andExpect(status().isOk()));
	}

	private long id(ResultActions action) throws Exception {
		Number value = JsonPath.read(action.andReturn().getResponse().getContentAsString(), "$.data.id");
		return value.longValue();
	}

	private ResultActions send(MockHttpServletRequestBuilder builder, Cookie cookie, Object body) throws Exception {
		return mockMvc.perform(builder.cookie(cookie).contentType(MediaType.APPLICATION_JSON)
				.content(mapper.writeValueAsString(body)));
	}

	private Cookie register() throws Exception {
		String email = "phase6-" + UUID.randomUUID() + "@duxuan.vn";
		mockMvc.perform(post("/api/auth/register").contentType(MediaType.APPLICATION_JSON)
						.content(mapper.writeValueAsString(Map.of(
								"fullName", "User phase 6", "email", email, "password", "User@123456"))))
				.andExpect(status().isOk());
		emails.add(email);
		return mockMvc.perform(post("/api/auth/login").contentType(MediaType.APPLICATION_JSON)
						.content(mapper.writeValueAsString(Map.of("email", email, "password", "User@123456"))))
				.andExpect(status().isOk())
				.andReturn().getResponse().getCookie("duxuan_access_token");
	}
}
