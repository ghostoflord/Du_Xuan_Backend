package com.duxuan.backend.user;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
public class AdminAccountSeeder implements ApplicationRunner {

	private static final Logger log = LoggerFactory.getLogger(AdminAccountSeeder.class);

	private final AdminSeedProperties properties;
	private final UserRepository userRepository;
	private final RoleRepository roleRepository;
	private final PasswordEncoder passwordEncoder;

	public AdminAccountSeeder(
			AdminSeedProperties properties,
			UserRepository userRepository,
			RoleRepository roleRepository,
			PasswordEncoder passwordEncoder) {
		this.properties = properties;
		this.userRepository = userRepository;
		this.roleRepository = roleRepository;
		this.passwordEncoder = passwordEncoder;
	}

	@Override
	@Transactional
	public void run(ApplicationArguments args) {
		if (!properties.isEnabled()) {
			return;
		}
		String email = properties.getEmail().trim().toLowerCase();
		if (userRepository.existsByEmail(email)) {
			return;
		}

		Role adminRole = roleRepository.findByName("ADMIN")
				.orElseThrow(() -> new IllegalStateException("Thiếu role ADMIN trong hệ thống"));
		Role userRole = roleRepository.findByName("USER")
				.orElseThrow(() -> new IllegalStateException("Thiếu role USER trong hệ thống"));

		User admin = new User();
		admin.setFullName(properties.getFullName());
		admin.setEmail(email);
		admin.setPasswordHash(passwordEncoder.encode(properties.getPassword()));
		admin.setStatus(UserStatus.ACTIVE);
		admin.getRoles().add(adminRole);
		admin.getRoles().add(userRole);
		userRepository.save(admin);
		log.info("Đã tạo tài khoản ADMIN mặc định: {}", email);
	}
}
