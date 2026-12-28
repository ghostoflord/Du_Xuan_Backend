-- Giai đoạn 5: lịch trình cá nhân
-- MVP: lịch trình riêng tư. is_public và share_token giữ theo thiết kế cho phiên bản sau.

CREATE TABLE itineraries (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    number_of_people INT NOT NULL DEFAULT 1,
    is_public BOOLEAN NOT NULL DEFAULT FALSE,
    share_token VARCHAR(100) NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_itineraries_share_token (share_token),
    KEY idx_itineraries_user_created (user_id, created_at),
    CONSTRAINT fk_itineraries_user FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT chk_itineraries_dates CHECK (end_date >= start_date),
    CONSTRAINT chk_itineraries_people CHECK (number_of_people > 0),
    CONSTRAINT chk_itineraries_status CHECK (status IN ('DRAFT', 'ACTIVE', 'COMPLETED', 'CANCELLED'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE itinerary_items (
    id BIGINT NOT NULL AUTO_INCREMENT,
    itinerary_id BIGINT NOT NULL,
    destination_id BIGINT NOT NULL,
    visit_date DATE NOT NULL,
    sort_order INT NOT NULL,
    planned_start_time TIME NULL,
    planned_duration INT NULL,
    note TEXT NULL,
    PRIMARY KEY (id),
    KEY idx_itinerary_items_order (itinerary_id, visit_date, sort_order),
    KEY idx_itinerary_items_destination (destination_id),
    CONSTRAINT fk_itinerary_items_itinerary FOREIGN KEY (itinerary_id) REFERENCES itineraries (id) ON DELETE CASCADE,
    CONSTRAINT fk_itinerary_items_destination FOREIGN KEY (destination_id) REFERENCES destinations (id),
    CONSTRAINT chk_itinerary_items_order CHECK (sort_order >= 0),
    CONSTRAINT chk_itinerary_items_duration CHECK (planned_duration IS NULL OR planned_duration > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
