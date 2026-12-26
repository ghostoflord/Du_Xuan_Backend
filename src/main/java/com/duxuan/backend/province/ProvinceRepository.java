package com.duxuan.backend.province;

import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;

public interface ProvinceRepository extends JpaRepository<Province, Long>, JpaSpecificationExecutor<Province> {

	boolean existsByCode(String code);

	boolean existsByCodeAndIdNot(String code, Long id);

	Optional<Province> findByIdAndStatus(Long id, ProvinceStatus status);

	List<Province> findByStatusOrderByNameAsc(ProvinceStatus status);
}
