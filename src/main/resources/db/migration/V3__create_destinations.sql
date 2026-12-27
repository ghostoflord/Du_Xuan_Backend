-- Giai đoạn 3: destinations, destination_categories, destination_images
-- Phạm vi dữ liệu mẫu: miền Bắc. Giá vé/giờ mở cửa để NULL vì chưa xác minh.
-- Không seed ảnh vì chưa có nguồn ảnh được cấp quyền.

CREATE TABLE destinations (
    id BIGINT NOT NULL AUTO_INCREMENT,
    province_id BIGINT NOT NULL,
    name VARCHAR(200) NOT NULL,
    slug VARCHAR(220) NOT NULL,
    address VARCHAR(500) NULL,
    description LONGTEXT NULL,
    latitude DECIMAL(10,7) NULL,
    longitude DECIMAL(10,7) NULL,
    opening_hours VARCHAR(255) NULL,
    ticket_price DECIMAL(12,2) NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_destinations_slug (slug),
    KEY idx_destinations_province (province_id),
    KEY idx_destinations_status (status),
    CONSTRAINT fk_destinations_province FOREIGN KEY (province_id) REFERENCES provinces (id),
    CONSTRAINT chk_destinations_status CHECK (status IN ('DRAFT', 'PUBLISHED', 'INACTIVE')),
    CONSTRAINT chk_destinations_ticket_price CHECK (ticket_price IS NULL OR ticket_price >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE destination_categories (
    destination_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    PRIMARY KEY (destination_id, category_id),
    KEY idx_destination_categories_category (category_id),
    CONSTRAINT fk_destination_categories_destination FOREIGN KEY (destination_id) REFERENCES destinations (id) ON DELETE CASCADE,
    CONSTRAINT fk_destination_categories_category FOREIGN KEY (category_id) REFERENCES categories (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE destination_images (
    id BIGINT NOT NULL AUTO_INCREMENT,
    destination_id BIGINT NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    caption VARCHAR(255) NULL,
    is_thumbnail BOOLEAN NOT NULL DEFAULT FALSE,
    display_order INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    KEY idx_destination_images_destination (destination_id),
    CONSTRAINT fk_destination_images_destination FOREIGN KEY (destination_id) REFERENCES destinations (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO provinces (code, name, description, status)
SELECT seed.code, seed.name, seed.description, 'ACTIVE'
FROM (
    SELECT 'HN' AS code, 'Hà Nội' AS name, 'Thành phố Hà Nội' AS description
    UNION ALL SELECT 'HP', 'Hải Phòng', 'Thành phố Hải Phòng'
    UNION ALL SELECT 'QNI', 'Quảng Ninh', 'Tỉnh Quảng Ninh'
    UNION ALL SELECT 'BNI', 'Bắc Ninh', 'Tỉnh Bắc Ninh'
    UNION ALL SELECT 'HYE', 'Hưng Yên', 'Tỉnh Hưng Yên'
    UNION ALL SELECT 'NBI', 'Ninh Bình', 'Tỉnh Ninh Bình'
    UNION ALL SELECT 'PTO', 'Phú Thọ', 'Tỉnh Phú Thọ'
    UNION ALL SELECT 'TQU', 'Tuyên Quang', 'Tỉnh Tuyên Quang'
    UNION ALL SELECT 'CBA', 'Cao Bằng', 'Tỉnh Cao Bằng'
    UNION ALL SELECT 'LCH', 'Lai Châu', 'Tỉnh Lai Châu'
    UNION ALL SELECT 'LCA', 'Lào Cai', 'Tỉnh Lào Cai'
    UNION ALL SELECT 'TNG', 'Thái Nguyên', 'Tỉnh Thái Nguyên'
    UNION ALL SELECT 'DBI', 'Điện Biên', 'Tỉnh Điện Biên'
    UNION ALL SELECT 'LSO', 'Lạng Sơn', 'Tỉnh Lạng Sơn'
    UNION ALL SELECT 'SLA', 'Sơn La', 'Tỉnh Sơn La'
) seed
WHERE NOT EXISTS (
    SELECT 1 FROM provinces p WHERE p.code = seed.code
);

INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, status
)
SELECT p.id, seed.name, seed.slug, seed.address, seed.description, seed.latitude, seed.longitude, 'PUBLISHED'
FROM (
    SELECT 'HN' AS province_code, 'Văn Miếu - Quốc Tử Giám' AS name, 'van-mieu-quoc-tu-giam' AS slug,
           '58 Quốc Tử Giám, Văn Miếu, Hà Nội' AS address,
           'Quần thể Văn Miếu - Quốc Tử Giám tại Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.' AS description,
           21.0277640 AS latitude, 105.8354870 AS longitude
    UNION ALL SELECT 'HN', 'Hồ Hoàn Kiếm', 'ho-hoan-kiem',
           'Hoàn Kiếm, Hà Nội',
           'Hồ Hoàn Kiếm ở trung tâm Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
           21.0285110, 105.8520200
    UNION ALL SELECT 'HN', 'Chùa Hương', 'chua-huong',
           'Hương Sơn, Mỹ Đức, Hà Nội',
           'Quần thể hương tích tại Mỹ Đức, Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
           20.6178000, 105.7525000
    UNION ALL SELECT 'QNI', 'Vịnh Hạ Long', 'vinh-ha-long',
           'Thành phố Hạ Long, Quảng Ninh',
           'Vịnh Hạ Long thuộc tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
           20.9100510, 107.1839020
    UNION ALL SELECT 'QNI', 'Yên Tử', 'yen-tu',
           'Uông Bí, Quảng Ninh',
           'Khu di tích Yên Tử tại Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
           21.1606000, 106.7183000
    UNION ALL SELECT 'NBI', 'Quần thể danh thắng Tràng An', 'trang-an',
           'Hoa Lư, Ninh Bình',
           'Quần thể danh thắng Tràng An tại Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
           20.2506000, 105.9144000
    UNION ALL SELECT 'LCA', 'Sa Pa', 'sa-pa',
           'Sa Pa, Lào Cai',
           'Khu du lịch Sa Pa thuộc tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
           22.3363600, 103.8437900
    UNION ALL SELECT 'HP', 'Đảo Cát Bà', 'dao-cat-ba',
           'Cát Hải, Hải Phòng',
           'Đảo Cát Bà thuộc thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
           20.7278000, 107.0482000
) seed
JOIN provinces p ON p.code = seed.province_code
WHERE NOT EXISTS (
    SELECT 1 FROM destinations d WHERE d.slug = seed.slug
);

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON (
    (d.slug = 'van-mieu-quoc-tu-giam' AND c.slug IN ('van-hoa-tam-linh', 'check-in'))
    OR (d.slug = 'ho-hoan-kiem' AND c.slug IN ('check-in'))
    OR (d.slug = 'chua-huong' AND c.slug IN ('van-hoa-tam-linh'))
    OR (d.slug = 'vinh-ha-long' AND c.slug IN ('thien-nhien', 'check-in'))
    OR (d.slug = 'yen-tu' AND c.slug IN ('van-hoa-tam-linh'))
    OR (d.slug = 'trang-an' AND c.slug IN ('thien-nhien', 'van-hoa-tam-linh'))
    OR (d.slug = 'sa-pa' AND c.slug IN ('thien-nhien', 'check-in'))
    OR (d.slug = 'dao-cat-ba' AND c.slug IN ('thien-nhien'))
)
WHERE NOT EXISTS (
    SELECT 1
    FROM destination_categories dc
    WHERE dc.destination_id = d.id AND dc.category_id = c.id
);
