package com.duxuan.backend.expense;

import com.duxuan.backend.itinerary.Itinerary;
import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "expenses")
public class Expense {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@ManyToOne(fetch = FetchType.LAZY, optional = false)
	@JoinColumn(name = "itinerary_id", nullable = false)
	private Itinerary itinerary;

	@Column(nullable = false, length = 200)
	private String name;

	@Column(nullable = false, length = 50)
	private String category;

	@Column(nullable = false, precision = 12, scale = 2)
	private BigDecimal amount;

	@Column(name = "expense_date", nullable = false)
	private LocalDate expenseDate;

	@Column(name = "expense_type", nullable = false, length = 20)
	private String expenseType;

	@Column(columnDefinition = "TEXT")
	private String note;
}
