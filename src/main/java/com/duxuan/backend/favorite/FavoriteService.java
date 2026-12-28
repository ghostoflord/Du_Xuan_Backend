package com.duxuan.backend.favorite;

import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.destination.Destination;
import com.duxuan.backend.destination.DestinationRepository;
import com.duxuan.backend.destination.DestinationStatus;
import com.duxuan.backend.destination.dto.DestinationSummaryResponse;
import com.duxuan.backend.province.ProvinceStatus;
import com.duxuan.backend.user.User;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class FavoriteService {

	public record FavoriteResponse(
			Long id,
			Long destinationId,
			boolean available,
			DestinationSummaryResponse destination,
			LocalDateTime createdAt) {
	}

	private final FavoriteRepository favoriteRepository;
	private final DestinationRepository destinationRepository;

	public FavoriteService(FavoriteRepository favoriteRepository, DestinationRepository destinationRepository) {
		this.favoriteRepository = favoriteRepository;
		this.destinationRepository = destinationRepository;
	}

	@Transactional(readOnly = true)
	public PageResponse<FavoriteResponse> list(Long userId, int page, int size) {
		int safePage = Math.max(page, 1);
		int safeSize = Math.min(Math.max(size, 1), 50);
		Page<Favorite> result = favoriteRepository.findByUser_Id(
				userId, PageRequest.of(safePage - 1, safeSize, Sort.by(Sort.Direction.DESC, "createdAt", "id")));
		return PageResponse.<FavoriteResponse>builder()
				.items(result.getContent().stream().map(this::response).toList())
				.page(safePage)
				.size(safeSize)
				.totalItems(result.getTotalElements())
				.totalPages(result.getTotalPages())
				.build();
	}

	@Transactional(readOnly = true)
	public List<Long> ids(Long userId) {
		return favoriteRepository.findDestinationIds(userId);
	}

	@Transactional
	public FavoriteResponse add(Long userId, Long destinationId) {
		User user = lockUser(userId);
		Destination destination = destinationRepository.findById(destinationId)
				.filter(this::available)
				.orElseThrow(() -> new BusinessException(
						ErrorCode.BAD_REQUEST, "Địa điểm không tồn tại hoặc chưa được công bố", HttpStatus.BAD_REQUEST));
		Optional<Favorite> existing = favoriteRepository.findByUser_IdAndDestination_Id(userId, destinationId);
		if (existing.isPresent()) {
			return response(existing.get());
		}
		Favorite favorite = new Favorite();
		favorite.setUser(user);
		favorite.setDestination(destination);
		return response(favoriteRepository.saveAndFlush(favorite));
	}

	@Transactional
	public void remove(Long userId, Long destinationId) {
		lockUser(userId);
		favoriteRepository.findByUser_IdAndDestination_Id(userId, destinationId)
				.ifPresent(favoriteRepository::delete);
	}

	private User lockUser(Long userId) {
		return favoriteRepository.lockUser(userId)
				.orElseThrow(() -> new BusinessException(
						ErrorCode.UNAUTHORIZED, "Chưa xác thực", HttpStatus.UNAUTHORIZED));
	}

	private boolean available(Destination d) {
		return d.getStatus() == DestinationStatus.PUBLISHED
				&& d.getProvince().getStatus() == ProvinceStatus.ACTIVE;
	}

	private FavoriteResponse response(Favorite f) {
		Destination d = f.getDestination();
		boolean available = available(d);
		return new FavoriteResponse(
				f.getId(), d.getId(), available,
				available ? DestinationSummaryResponse.from(d) : null,
				f.getCreatedAt());
	}
}
