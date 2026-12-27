package com.duxuan.backend.destination;

import java.util.Optional;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface DestinationRepository extends JpaRepository<Destination, Long>, JpaSpecificationExecutor<Destination> {

	boolean existsBySlug(String slug);

	boolean existsBySlugAndIdNot(String slug, Long id);

	boolean existsByCategories_Id(Long categoryId);

	@EntityGraph(attributePaths = {"province", "categories"})
	@Query("select distinct d from Destination d where d.id = :id")
	Optional<Destination> findWithDetailsById(@Param("id") Long id);

	@EntityGraph(attributePaths = {"province", "categories"})
	@Query("select distinct d from Destination d where d.id = :id and d.status = :status")
	Optional<Destination> findWithDetailsByIdAndStatus(@Param("id") Long id, @Param("status") DestinationStatus status);
}
