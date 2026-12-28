package com.duxuan.backend.itinerary;

import com.duxuan.backend.destination.Destination;
import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalTime;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "itinerary_items")
public class ItineraryItem {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@ManyToOne(fetch = FetchType.LAZY, optional = false)
	@JoinColumn(name = "itinerary_id", nullable = false)
	private Itinerary itinerary;

	@ManyToOne(fetch = FetchType.LAZY, optional = false)
	@JoinColumn(name = "destination_id", nullable = false)
	private Destination destination;

	@Column(name = "visit_date", nullable = false)
	private LocalDate visitDate;

	@Column(name = "sort_order", nullable = false)
	private Integer sortOrder;

	@Column(name = "planned_start_time")
	private LocalTime plannedStartTime;

	@Column(name = "planned_duration")
	private Integer plannedDuration;

	@Column(columnDefinition = "TEXT")
	private String note;
}
