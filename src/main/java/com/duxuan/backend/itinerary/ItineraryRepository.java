package com.duxuan.backend.itinerary;

import jakarta.persistence.LockModeType;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ItineraryRepository extends JpaRepository<Itinerary, Long> {

	Page<Itinerary> findByUser_Id(Long userId, Pageable pageable);

	Optional<Itinerary> findByIdAndUser_Id(Long id, Long userId);

	@Lock(LockModeType.PESSIMISTIC_WRITE)
	@Query("select i from Itinerary i where i.id = :id and i.user.id = :userId")
	Optional<Itinerary> findOwnedForUpdate(@Param("id") Long id, @Param("userId") Long userId);
}
