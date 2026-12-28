package com.duxuan.backend.itinerary;

import java.time.LocalDate;
import java.util.Collection;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ItineraryItemRepository extends JpaRepository<ItineraryItem, Long> {

	@Query("""
			select item from ItineraryItem item
			join fetch item.destination d
			join fetch d.province
			where item.itinerary.id = :itineraryId
			order by item.visitDate asc, item.sortOrder asc, item.id asc
			""")
	List<ItineraryItem> findDetails(@Param("itineraryId") Long itineraryId);

	List<ItineraryItem> findByItinerary_IdAndVisitDateOrderBySortOrderAscIdAsc(Long itineraryId, LocalDate visitDate);

	@Query("""
			select item.itinerary.id, count(item)
			from ItineraryItem item
			where item.itinerary.id in :ids
			group by item.itinerary.id
			""")
	List<Object[]> countByItineraries(@Param("ids") Collection<Long> ids);

	@Modifying
	@Query("delete from ItineraryItem item where item.itinerary.id = :itineraryId")
	void deleteByItinerary(@Param("itineraryId") Long itineraryId);
}
