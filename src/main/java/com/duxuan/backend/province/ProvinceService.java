package com.duxuan.backend.province;

import com.duxuan.backend.common.BusinessException;
import com.duxuan.backend.common.ErrorCode;
import com.duxuan.backend.common.PageResponse;
import com.duxuan.backend.province.dto.ProvinceRequest;
import com.duxuan.backend.province.dto.ProvinceResponse;
import com.duxuan.backend.province.dto.UpdateProvinceStatusRequest;
import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class ProvinceService {

	private final ProvinceRepository provinceRepository;

	public ProvinceService(ProvinceRepository provinceRepository) {
		this.provinceRepository = provinceRepository;
	}

	@Transactional(readOnly = true)
	public List<ProvinceResponse> listPublic(String q) {
		if (q == null || q.isBlank()) {
			return provinceRepository.findByStatusOrderByNameAsc(ProvinceStatus.ACTIVE).stream()
					.map(ProvinceResponse::from)
					.toList();
		}
		return provinceRepository.findAll(publicSpec(q), Sort.by(Sort.Direction.ASC, "name")).stream()
				.map(ProvinceResponse::from)
				.toList();
	}

	@Transactional(readOnly = true)
	public ProvinceResponse getPublic(Long id) {
		Province province = provinceRepository.findByIdAndStatus(id, ProvinceStatus.ACTIVE)
				.orElseThrow(() -> notFound());
		return ProvinceResponse.from(province);
	}

	@Transactional(readOnly = true)
	public PageResponse<ProvinceResponse> listAdmin(String q, ProvinceStatus status, int page, int size) {
		int safePage = Math.max(page, 1);
		int safeSize = Math.min(Math.max(size, 1), 50);
		PageRequest pageable = PageRequest.of(safePage - 1, safeSize, Sort.by(Sort.Direction.ASC, "name"));
		Page<Province> result = provinceRepository.findAll(adminSpec(q, status), pageable);
		return PageResponse.<ProvinceResponse>builder()
				.items(result.getContent().stream().map(ProvinceResponse::from).toList())
				.page(safePage)
				.size(safeSize)
				.totalItems(result.getTotalElements())
				.totalPages(result.getTotalPages())
				.build();
	}

	@Transactional(readOnly = true)
	public ProvinceResponse getAdmin(Long id) {
		return ProvinceResponse.from(requireProvince(id));
	}

	@Transactional
	public ProvinceResponse create(ProvinceRequest request) {
		String code = normalizeCode(request.getCode());
		if (provinceRepository.existsByCode(code)) {
			throw duplicateCode();
		}
		Province province = new Province();
		apply(province, request, code);
		province.setStatus(ProvinceStatus.ACTIVE);
		return ProvinceResponse.from(provinceRepository.save(province));
	}

	@Transactional
	public ProvinceResponse update(Long id, ProvinceRequest request) {
		Province province = requireProvince(id);
		String code = normalizeCode(request.getCode());
		if (provinceRepository.existsByCodeAndIdNot(code, id)) {
			throw duplicateCode();
		}
		apply(province, request, code);
		return ProvinceResponse.from(provinceRepository.save(province));
	}

	@Transactional
	public ProvinceResponse updateStatus(Long id, UpdateProvinceStatusRequest request) {
		Province province = requireProvince(id);
		province.setStatus(request.getStatus());
		return ProvinceResponse.from(provinceRepository.save(province));
	}

	private void apply(Province province, ProvinceRequest request, String code) {
		province.setCode(code);
		province.setName(request.getName().trim());
		province.setDescription(blankToNull(request.getDescription()));
	}

	private Province requireProvince(Long id) {
		return provinceRepository.findById(id).orElseThrow(this::notFound);
	}

	private Specification<Province> publicSpec(String q) {
		return (root, query, cb) -> {
			List<Predicate> predicates = new ArrayList<>();
			predicates.add(cb.equal(root.get("status"), ProvinceStatus.ACTIVE));
			predicates.add(searchPredicate(root, cb, q));
			return cb.and(predicates.toArray(Predicate[]::new));
		};
	}

	private Specification<Province> adminSpec(String q, ProvinceStatus status) {
		return (root, query, cb) -> {
			List<Predicate> predicates = new ArrayList<>();
			if (q != null && !q.isBlank()) {
				predicates.add(searchPredicate(root, cb, q));
			}
			if (status != null) {
				predicates.add(cb.equal(root.get("status"), status));
			}
			return cb.and(predicates.toArray(Predicate[]::new));
		};
	}

	private Predicate searchPredicate(
			jakarta.persistence.criteria.Root<Province> root,
			jakarta.persistence.criteria.CriteriaBuilder cb,
			String q) {
		String like = "%" + q.trim().toLowerCase(Locale.ROOT) + "%";
		return cb.or(
				cb.like(cb.lower(root.get("name")), like),
				cb.like(cb.lower(root.get("code")), like));
	}

	private String normalizeCode(String code) {
		return code.trim().toUpperCase(Locale.ROOT);
	}

	private String blankToNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}

	private BusinessException notFound() {
		return new BusinessException(ErrorCode.NOT_FOUND, "Không tìm thấy tỉnh/thành", HttpStatus.NOT_FOUND);
	}

	private BusinessException duplicateCode() {
		return new BusinessException(ErrorCode.CONFLICT, "Mã tỉnh đã tồn tại", HttpStatus.CONFLICT);
	}
}
