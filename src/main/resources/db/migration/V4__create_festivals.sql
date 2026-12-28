-- Giai đoạn 4: festivals, festival_destinations
-- MVP: mỗi lễ hội một khoảng start_date/end_date. Không tạo festival_occurrences.
-- Không seed ảnh vì chưa có nguồn ảnh được cấp quyền.
-- Thời gian tổ chức để Admin xác minh trước khi vận hành công khai.

CREATE TABLE festivals (
    id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    description TEXT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    image_url VARCHAR(500) NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
    PRIMARY KEY (id),
    KEY idx_festivals_status (status),
    KEY idx_festivals_start_date (start_date),
    CONSTRAINT chk_festivals_status CHECK (status IN ('DRAFT', 'PUBLISHED', 'CANCELLED')),
    CONSTRAINT chk_festivals_dates CHECK (end_date >= start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE festival_destinations (
    festival_id BIGINT NOT NULL,
    destination_id BIGINT NOT NULL,
    PRIMARY KEY (festival_id, destination_id),
    KEY idx_festival_destinations_destination (destination_id),
    CONSTRAINT fk_festival_destinations_festival FOREIGN KEY (festival_id) REFERENCES festivals (id) ON DELETE CASCADE,
    CONSTRAINT fk_festival_destinations_destination FOREIGN KEY (destination_id) REFERENCES destinations (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO festivals (name, description, start_date, end_date, status)
SELECT seed.name, seed.description, seed.start_date, seed.end_date, 'PUBLISHED'
FROM (
    SELECT 'Lễ hội chùa Hương' AS name,
           'Lễ hội chùa Hương tại Mỹ Đức, Hà Nội. Thời gian tổ chức cần được xác minh trước khi vận hành công khai.' AS description,
           DATE '2027-02-11' AS start_date,
           DATE '2027-03-23' AS end_date
    UNION ALL SELECT 'Lễ hội Yên Tử',
           'Lễ hội Yên Tử tại Quảng Ninh. Thời gian tổ chức cần được xác minh trước khi vận hành công khai.',
           DATE '2027-02-22',
           DATE '2027-04-16'
    UNION ALL SELECT 'Hội Lim',
           'Hội Lim gắn với dân ca quan họ tại Bắc Ninh. Thời gian tổ chức cần được xác minh trước khi vận hành công khai.',
           DATE '2027-02-19',
           DATE '2027-02-21'
) seed
WHERE NOT EXISTS (
    SELECT 1 FROM festivals f WHERE f.name = seed.name
);

INSERT INTO festival_destinations (festival_id, destination_id)
SELECT f.id, d.id
FROM festivals f
JOIN destinations d ON (
    (f.name = 'Lễ hội chùa Hương' AND d.slug = 'chua-huong')
    OR (f.name = 'Lễ hội Yên Tử' AND d.slug = 'yen-tu')
)
WHERE NOT EXISTS (
    SELECT 1
    FROM festival_destinations fd
    WHERE fd.festival_id = f.id AND fd.destination_id = d.id
);
