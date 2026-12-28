package com.duxuan.backend.config;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.Test;

class ProductionConfigCheckTests {

	private static final String SECRET = "a".repeat(64);

	@Test
	void acceptsConfiguredProductionValues() {
		assertDoesNotThrow(() -> new ProductionConfigCheck(
				SECRET, true, "StrongProductionPassword", "https://duxuan.example"));
	}

	@Test
	void rejectsUnsafeProductionValues() {
		assertThrows(IllegalStateException.class, () -> new ProductionConfigCheck(
				"short", true, "StrongProductionPassword", "https://duxuan.example"));
		assertThrows(IllegalStateException.class, () -> new ProductionConfigCheck(
				SECRET, true, "Admin@123456", "https://duxuan.example"));
		assertThrows(IllegalStateException.class, () -> new ProductionConfigCheck(
				SECRET, true, "StrongProductionPassword", "*"));
	}
}
