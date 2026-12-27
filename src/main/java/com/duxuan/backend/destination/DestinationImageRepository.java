package com.duxuan.backend.destination;

import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DestinationImageRepository extends JpaRepository<DestinationImage, Long> {

	List<DestinationImage> findByDestinationIdOrderByDisplayOrderAscIdAsc(Long destinationId);

	Optional<DestinationImage> findByIdAndDestinationId(Long id, Long destinationId);

	long countByDestinationId(Long destinationId);
}
