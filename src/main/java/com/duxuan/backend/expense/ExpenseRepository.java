package com.duxuan.backend.expense;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ExpenseRepository extends JpaRepository<Expense, Long> {

	Optional<Expense> findByIdAndItinerary_Id(Long id, Long itineraryId);

	@Query("""
			select e from Expense e
			where e.itinerary.id = :itineraryId
			and (:type is null or e.expenseType = :type)
			and (:category is null or e.category = :category)
			order by e.expenseDate asc, e.id asc
			""")
	List<Expense> findFiltered(
			@Param("itineraryId") Long itineraryId,
			@Param("type") String type,
			@Param("category") String category);

	@Query("""
			select e.expenseType, e.category, sum(e.amount)
			from Expense e
			where e.itinerary.id = :itineraryId
			group by e.expenseType, e.category
			""")
	List<Object[]> sumByTypeAndCategory(@Param("itineraryId") Long itineraryId);

	@Query("""
			select sum(e.amount) from Expense e
			where e.itinerary.id = :itineraryId
			and (:type is null or e.expenseType = :type)
			and (:category is null or e.category = :category)
			""")
	BigDecimal sumFiltered(
			@Param("itineraryId") Long itineraryId,
			@Param("type") String type,
			@Param("category") String category);
}
