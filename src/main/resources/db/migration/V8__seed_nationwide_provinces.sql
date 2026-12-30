-- Giai đoạn 7: bổ sung tỉnh/thành toàn quốc theo danh mục 34 đơn vị cấp tỉnh
-- từ 1/7/2025 (Quyết định 19/2025/QĐ-TTg). Giữ mã chữ đang dùng cho 15 tỉnh seed.
-- Không thêm địa điểm khi chưa có nguồn xác minh.

INSERT INTO provinces (code, name, description, status)
SELECT seed.code, seed.name, seed.description, 'ACTIVE'
FROM (
    SELECT 'THA' AS code, 'Thanh Hóa' AS name, 'Tỉnh Thanh Hóa' AS description
    UNION ALL SELECT 'NAN', 'Nghệ An', 'Tỉnh Nghệ An'
    UNION ALL SELECT 'HTH', 'Hà Tĩnh', 'Tỉnh Hà Tĩnh'
    UNION ALL SELECT 'QTI', 'Quảng Trị', 'Tỉnh Quảng Trị'
    UNION ALL SELECT 'HUE', 'Huế', 'Thành phố Huế'
    UNION ALL SELECT 'DNG', 'Đà Nẵng', 'Thành phố Đà Nẵng'
    UNION ALL SELECT 'QNG', 'Quảng Ngãi', 'Tỉnh Quảng Ngãi'
    UNION ALL SELECT 'GLA', 'Gia Lai', 'Tỉnh Gia Lai'
    UNION ALL SELECT 'KHO', 'Khánh Hòa', 'Tỉnh Khánh Hòa'
    UNION ALL SELECT 'DLK', 'Đắk Lắk', 'Tỉnh Đắk Lắk'
    UNION ALL SELECT 'LDG', 'Lâm Đồng', 'Tỉnh Lâm Đồng'
    UNION ALL SELECT 'DNI', 'Đồng Nai', 'Tỉnh Đồng Nai'
    UNION ALL SELECT 'HCM', 'Hồ Chí Minh', 'Thành phố Hồ Chí Minh'
    UNION ALL SELECT 'TNI', 'Tây Ninh', 'Tỉnh Tây Ninh'
    UNION ALL SELECT 'DTP', 'Đồng Tháp', 'Tỉnh Đồng Tháp'
    UNION ALL SELECT 'VLO', 'Vĩnh Long', 'Tỉnh Vĩnh Long'
    UNION ALL SELECT 'AGI', 'An Giang', 'Tỉnh An Giang'
    UNION ALL SELECT 'CTO', 'Cần Thơ', 'Thành phố Cần Thơ'
    UNION ALL SELECT 'CMU', 'Cà Mau', 'Tỉnh Cà Mau'
) seed
WHERE NOT EXISTS (
    SELECT 1 FROM provinces p WHERE p.code = seed.code
);
