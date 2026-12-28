-- Giai đoạn 6: chi phí và địa điểm yêu thích

CREATE TABLE expenses (
    id BIGINT NOT NULL AUTO_INCREMENT,
    itinerary_id BIGINT NOT NULL,
    name VARCHAR(200) NOT NULL,
    category VARCHAR(50) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    expense_date DATE NOT NULL,
    expense_type VARCHAR(20) NOT NULL,
    note TEXT NULL,
    PRIMARY KEY (id),
    KEY idx_expenses_itinerary_type_date (itinerary_id, expense_type, expense_date),
    CONSTRAINT fk_expenses_itinerary FOREIGN KEY (itinerary_id) REFERENCES itineraries (id) ON DELETE CASCADE,
    CONSTRAINT chk_expenses_amount CHECK (amount >= 0),
    CONSTRAINT chk_expenses_category CHECK (category IN ('TRANSPORT', 'FOOD', 'TICKET', 'HOTEL', 'OTHER')),
    CONSTRAINT chk_expenses_type CHECK (expense_type IN ('PLANNED', 'ACTUAL'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE favorites (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    destination_id BIGINT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_favorites_user_destination (user_id, destination_id),
    KEY idx_favorites_destination (destination_id),
    CONSTRAINT fk_favorites_user FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_favorites_destination FOREIGN KEY (destination_id) REFERENCES destinations (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
