package com.duxuan.backend.itinerary;

import static org.junit.jupiter.api.Assertions.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.duxuan.backend.destination.Destination;
import com.duxuan.backend.destination.DestinationRepository;
import com.duxuan.backend.destination.DestinationStatus;
import com.jayway.jsonpath.JsonPath;
import jakarta.servlet.http.Cookie;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.web.servlet.MvcResult;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;
import tools.jackson.databind.ObjectMapper;

@SpringBootTest
@AutoConfigureMockMvc
class ItineraryApiTests {

	@Autowired
	private MockMvc mockMvc;
	@Autowired
	private ObjectMapper objectMapper;
	@Autowired
	private DestinationRepository destinationRepository;
	@Autowired
	private JdbcTemplate jdbcTemplate;

	private final List<Long> createdTrips = new ArrayList<>();
	private final List<Long> createdDestinations = new ArrayList<>();
	private final List<String> createdEmails = new ArrayList<>();
	private Cookie owner;
	private List<Long> destinations;

	@BeforeEach
	void setUp() throws Exception {
		owner = register();
		MvcResult result = mockMvc.perform(get("/api/destinations").param("size", "2"))
				.andExpect(status().isOk()).andReturn();
		List<Number> ids = JsonPath.read(result.getResponse().getContentAsString(), "$.data.items[*].id");
		destinations = ids.stream().map(Number::longValue).toList();
		assertEquals(2, destinations.size());
	}

	@AfterEach
	void cleanUp() {
		for (Long id : createdTrips) {
			jdbcTemplate.update("delete from itinerary_items where itinerary_id = ?", id);
			jdbcTemplate.update("delete from itineraries where id = ?", id);
		}
		for (Long id : createdDestinations) {
			jdbcTemplate.update("delete from destinations where id = ?", id);
		}
		for (String email : createdEmails) {
			jdbcTemplate.update("delete ur from user_roles ur join users u on u.id = ur.user_id where u.email = ?", email);
			jdbcTemplate.update("delete from users where email = ?", email);
		}
	}

	@Test
	void rejectsCoercedValuesAndReturnsConsistentRequestErrors() throws Exception {
		long trip = createTrip(owner);
		String base = "/api/itineraries/" + trip;
		for (Map<String, Object> change : List.<Map<String, Object>>of(
				Map.of("numberOfPeople", 1.5),
				Map.of("numberOfPeople", 99999999999L),
				Map.of("status", 1),
				Map.of("status", "1"),
				Map.of("status", "UNKNOWN"))) {
			Map<String, Object> body = tripPayload();
			body.putAll(change);
			send(put(base), owner, body)
					.andExpect(status().isBadRequest())
					.andExpect(jsonPath("$.success").value(false));
		}
		Map<String, Object> valid = tripPayload();
		valid.put("status", "ACTIVE");
		send(put(base), owner, valid)
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.status").value("ACTIVE"));

		Map<String, Object> item = itemPayload(destinations.get(0), "2027-02-10");
		item.put("plannedDuration", 2.5);
		send(post(base + "/items"), owner, item).andExpect(status().isBadRequest());

		mockMvc.perform(patch(base).cookie(owner))
				.andExpect(status().isMethodNotAllowed())
				.andExpect(jsonPath("$.success").value(false));
		mockMvc.perform(post("/api/itineraries").cookie(owner)
						.contentType(MediaType.TEXT_PLAIN).content("invalid"))
				.andExpect(status().isUnsupportedMediaType())
				.andExpect(jsonPath("$.success").value(false));
		mockMvc.perform(get(base).cookie(new Cookie("duxuan_access_token", "invalid-token")))
				.andExpect(status().isUnauthorized());
	}

	@Test
	void ownerManagesTripAndDailyItems() throws Exception {
		long trip = createTrip(owner);
		String base = "/api/itineraries/" + trip;

		addItem(trip, destinations.get(0), "2027-02-10");
		addItem(trip, destinations.get(1), "2027-02-10");
		MvcResult added = addItem(trip, destinations.get(0), "2027-02-11");
		List<Long> items = itemIds(added);
		assertEquals(3, items.size());

		send(put(base + "/items/order"), owner,
				Map.of("visitDate", "2027-02-10", "itemIds", List.of(items.get(1), items.get(0))))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.items[0].id").value(items.get(1)))
				.andExpect(jsonPath("$.data.items[0].sortOrder").value(0))
				.andExpect(jsonPath("$.data.items[1].id").value(items.get(0)));

		send(put(base + "/items/order"), owner,
				Map.of("visitDate", "2027-02-10", "itemIds", List.of(items.get(0), items.get(0))))
				.andExpect(status().isBadRequest());
		send(put(base + "/items/order"), owner,
				Map.of("visitDate", "2027-02-10", "itemIds", List.of(items.get(0), items.get(2))))
				.andExpect(status().isBadRequest());

		Map<String, Object> shorter = tripPayload();
		shorter.put("endDate", "2027-02-10");
		send(put(base), owner, shorter).andExpect(status().isBadRequest());

		Map<String, Object> moved = itemPayload(destinations.get(0), "2027-02-10");
		moved.put("note", "Đã chuyển ngày");
		moved.put("plannedStartTime", "09:30");
		moved.put("plannedDuration", 60);
		send(put(base + "/items/" + items.get(2)), owner, moved)
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.items[2].id").value(items.get(2)))
				.andExpect(jsonPath("$.data.items[2].sortOrder").value(2))
				.andExpect(jsonPath("$.data.items[2].note").value("Đã chuyển ngày"));

		shorter.put("name", "Chuyến đi đã sửa");
		shorter.put("status", "ACTIVE");
		send(put(base), owner, shorter)
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.name").value("Chuyến đi đã sửa"))
				.andExpect(jsonPath("$.data.status").value("ACTIVE"));

		mockMvc.perform(delete(base + "/items/" + items.get(1)).cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.items.length()").value(2))
				.andExpect(jsonPath("$.data.items[0].sortOrder").value(0))
				.andExpect(jsonPath("$.data.items[1].sortOrder").value(1));

		mockMvc.perform(get("/api/itineraries/my").cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.totalItems").value(1))
				.andExpect(jsonPath("$.data.items[0].itemCount").value(2));

		mockMvc.perform(delete(base).cookie(owner)).andExpect(status().isOk());
		mockMvc.perform(get(base).cookie(owner)).andExpect(status().isNotFound());
		assertEquals(0, jdbcTemplate.queryForObject(
				"select count(*) from itinerary_items where itinerary_id = ?", Integer.class, trip));
		assertTrue(destinationRepository.existsById(destinations.get(0)));
	}

	@Test
	void onlyOwnerCanAccessItinerary() throws Exception {
		long trip = createTrip(owner);
		long item = itemIds(addItem(trip, destinations.get(0), "2027-02-10")).getFirst();
		String base = "/api/itineraries/" + trip;
		Cookie other = register();
		Cookie admin = login("admin@duxuan.vn", "Admin@123456");

		mockMvc.perform(get("/api/itineraries/my")).andExpect(status().isUnauthorized());
		mockMvc.perform(get(base)).andExpect(status().isUnauthorized());
		mockMvc.perform(post("/api/itineraries").contentType(MediaType.APPLICATION_JSON)
				.content(objectMapper.writeValueAsString(tripPayload()))).andExpect(status().isUnauthorized());

		for (Cookie stranger : List.of(other, admin)) {
			mockMvc.perform(get(base).cookie(stranger)).andExpect(status().isNotFound());
			send(put(base), stranger, tripPayload()).andExpect(status().isNotFound());
			mockMvc.perform(delete(base).cookie(stranger)).andExpect(status().isNotFound());
			send(post(base + "/items"), stranger, itemPayload(destinations.get(0), "2027-02-10"))
					.andExpect(status().isNotFound());
			send(put(base + "/items/" + item), stranger, itemPayload(destinations.get(0), "2027-02-10"))
					.andExpect(status().isNotFound());
			mockMvc.perform(delete(base + "/items/" + item).cookie(stranger)).andExpect(status().isNotFound());
			send(put(base + "/items/order"), stranger,
					Map.of("visitDate", "2027-02-10", "itemIds", List.of(item)))
					.andExpect(status().isNotFound());
		}

		mockMvc.perform(get("/api/itineraries/my").cookie(other))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.totalItems").value(0));

		long otherTrip = createTrip(other);
		mockMvc.perform(delete("/api/itineraries/" + otherTrip + "/items/" + item).cookie(other))
				.andExpect(status().isNotFound());
		mockMvc.perform(get(base).cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.items.length()").value(1));
	}

	@Test
	void rejectsInvalidDataAndUnpublishedDestinations() throws Exception {
		List<Map<String, Object>> invalid = List.of(
				Map.of("name", " "),
				Map.of("endDate", "2027-02-09"),
				Map.of("numberOfPeople", 0),
				Map.of("status", "UNKNOWN"),
				Map.of("startDate", "2027-02-30"));
		for (Map<String, Object> change : invalid) {
			Map<String, Object> payload = tripPayload();
			payload.putAll(change);
			send(post("/api/itineraries"), owner, payload).andExpect(status().isBadRequest());
		}

		long trip = createTrip(owner);
		String base = "/api/itineraries/" + trip;
		send(post(base + "/items"), owner, itemPayload(destinations.get(0), "2027-02-12"))
				.andExpect(status().isBadRequest());
		Map<String, Object> badDuration = itemPayload(destinations.get(0), "2027-02-10");
		badDuration.put("plannedDuration", 0);
		send(post(base + "/items"), owner, badDuration).andExpect(status().isBadRequest());

		Destination source = destinationRepository.findWithDetailsById(destinations.get(0)).orElseThrow();
		Destination hidden = new Destination();
		hidden.setProvince(source.getProvince());
		hidden.setName("Địa điểm nháp kiểm thử lịch trình");
		hidden.setSlug("itinerary-test-" + UUID.randomUUID());
		hidden.setStatus(DestinationStatus.DRAFT);
		hidden = destinationRepository.saveAndFlush(hidden);
		createdDestinations.add(hidden.getId());

		send(post(base + "/items"), owner, itemPayload(hidden.getId(), "2027-02-10"))
				.andExpect(status().isBadRequest());

		hidden.setStatus(DestinationStatus.PUBLISHED);
		destinationRepository.saveAndFlush(hidden);
		addItem(trip, hidden.getId(), "2027-02-10");

		hidden.setStatus(DestinationStatus.INACTIVE);
		destinationRepository.saveAndFlush(hidden);
		send(post(base + "/items"), owner, itemPayload(hidden.getId(), "2027-02-10"))
				.andExpect(status().isBadRequest());
		mockMvc.perform(get(base).cookie(owner))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.items[0].available").value(false))
				.andExpect(jsonPath("$.data.items[0].destinationName").value("Địa điểm hiện không còn được công bố"));
	}

	private Map<String, Object> tripPayload() {
		Map<String, Object> payload = new HashMap<>();
		payload.put("name", "Chuyến đi kiểm thử");
		payload.put("startDate", "2027-02-10");
		payload.put("endDate", "2027-02-11");
		payload.put("numberOfPeople", 2);
		return payload;
	}

	private Map<String, Object> itemPayload(Long destinationId, String date) {
		Map<String, Object> payload = new HashMap<>();
		payload.put("destinationId", destinationId);
		payload.put("visitDate", date);
		return payload;
	}

	private long createTrip(Cookie cookie) throws Exception {
		MvcResult result = send(post("/api/itineraries"), cookie, tripPayload())
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.status").value("DRAFT"))
				.andReturn();
		Number id = JsonPath.read(result.getResponse().getContentAsString(), "$.data.id");
		createdTrips.add(id.longValue());
		return id.longValue();
	}

	private MvcResult addItem(long trip, Long destination, String date) throws Exception {
		return send(post("/api/itineraries/" + trip + "/items"), owner, itemPayload(destination, date))
				.andExpect(status().isOk()).andReturn();
	}

	private List<Long> itemIds(MvcResult result) throws Exception {
		List<Number> ids = JsonPath.read(result.getResponse().getContentAsString(), "$.data.items[*].id");
		return ids.stream().map(Number::longValue).toList();
	}

	private org.springframework.test.web.servlet.ResultActions send(
			MockHttpServletRequestBuilder builder, Cookie cookie, Object body) throws Exception {
		return mockMvc.perform(builder.cookie(cookie)
				.contentType(MediaType.APPLICATION_JSON)
				.content(objectMapper.writeValueAsString(body)));
	}

	private Cookie register() throws Exception {
		String email = "itinerary-" + UUID.randomUUID() + "@duxuan.vn";
		mockMvc.perform(post("/api/auth/register")
						.contentType(MediaType.APPLICATION_JSON)
						.content(objectMapper.writeValueAsString(Map.of(
								"fullName", "User itinerary",
								"email", email,
								"password", "User@123456"))))
				.andExpect(status().isOk());
		createdEmails.add(email);
		return login(email, "User@123456");
	}

	private Cookie login(String email, String password) throws Exception {
		MvcResult result = mockMvc.perform(post("/api/auth/login")
						.contentType(MediaType.APPLICATION_JSON)
						.content(objectMapper.writeValueAsString(Map.of("email", email, "password", password))))
				.andExpect(status().isOk())
				.andReturn();
		return result.getResponse().getCookie("duxuan_access_token");
	}
}
