package com.duxuan.backend.festival;

import java.util.Optional;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface FestivalRepository extends JpaRepository<Festival, Long>, JpaSpecificationExecutor<Festival> {

	@EntityGraph(attributePaths = {"destinations", "destinations.province"})
	@Query("select distinct f from Festival f where f.id = :id")
	Optional<Festival> findWithDetailsById(@Param("id") Long id);

	@EntityGraph(attributePaths = {"destinations", "destinations.province"})
	@Query("select distinct f from Festival f where f.id = :id and f.status = :status")
	Optional<Festival> findWithDetailsByIdAndStatus(@Param("id") Long id, @Param("status") FestivalStatus status);
}
