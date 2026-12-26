-- Giai đoạn 2: provinces, categories theo Database Design
-- Không tạo destinations. Không seed tỉnh vì phạm vi địa lý còn mở.

CREATE TABLE provinces (
    id BIGINT NOT NULL AUTO_INCREMENT,
    code VARCHAR(20) NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    PRIMARY KEY (id),
    UNIQUE KEY uk_provinces_code (code),
    CONSTRAINT chk_provinces_status CHECK (status IN ('ACTIVE', 'INACTIVE'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE categories (
    id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) NOT NULL,
    description TEXT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_categories_slug (slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO categories (name, slug, description) VALUES
    ('Thiên nhiên', 'thien-nhien', 'Danh lam thắng cảnh, núi, biển, hồ và cảnh quan thiên nhiên.'),
    ('Văn hóa – tâm linh', 'van-hoa-tam-linh', 'Di tích, đền chùa và không gian văn hóa – tâm linh.'),
    ('Vui chơi', 'vui-choi', 'Điểm vui chơi, giải trí và hoạt động trải nghiệm.'),
    ('Ẩm thực', 'am-thuc', 'Điểm thưởng thức ẩm thực địa phương.'),
    ('Check-in', 'check-in', 'Địa điểm chụp ảnh và check-in.');
