package com.duxuan.backend.favorite;

import com.duxuan.backend.user.User;
import jakarta.persistence.LockModeType;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface FavoriteRepository extends JpaRepository<Favorite, Long> {

	Optional<Favorite> findByUser_IdAndDestination_Id(Long userId, Long destinationId);

	@EntityGraph(attributePaths = {"destination", "destination.province"})
	Page<Favorite> findByUser_Id(Long userId, Pageable pageable);

	@Query("select f.destination.id from Favorite f where f.user.id = :userId order by f.createdAt desc, f.id desc")
	List<Long> findDestinationIds(@Param("userId") Long userId);

	@Lock(LockModeType.PESSIMISTIC_WRITE)
	@Query("select u from User u where u.id = :userId")
	Optional<User> lockUser(@Param("userId") Long userId);
}
