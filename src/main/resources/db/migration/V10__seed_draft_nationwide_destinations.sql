-- Giai đoạn 7: seed 321 địa điểm DRAFT toàn quốc kèm danh mục và ảnh Wikimedia Commons.
-- Khách/User chỉ thấy PUBLISHED. Giờ mở cửa và giá vé để NULL vì chưa xác minh.
-- DU XUÂN | Dữ liệu địa điểm du lịch | MySQL 8 | UTF-8
-- Dữ liệu DRAFT; chưa xác minh trực tiếp tình trạng tiếp khách của từng điểm tại ngày 30/12/2026.
-- Không khẳng định giờ hoạt động, giá vé hoặc khả năng tiếp cận thực tế; cần kiểm tra trước khi công khai.
-- Tọa độ lấy từ Wikidata, OpenStreetMap hoặc nguồn ghi riêng từng địa điểm; 7 chữ số sau dấu chấm là định dạng lưu trữ, không phải cam kết độ chính xác GPS.
-- Địa chỉ sử dụng đơn vị hành chính sau sắp xếp 2025; địa điểm trải rộng hoặc chưa xác định xã/phường đủ chắc chắn chỉ ghi tỉnh/thành.
-- Tất cả URL ảnh đã được đối chiếu với Wikimedia Commons API imageinfo và thông tin giấy phép/tác giả tại thời điểm thu thập.
-- Đã kiểm tra HTTP 200 riêng cho 24/321 ảnh đại diện; chưa kiểm tra tải trực tiếp từng URL còn lại, cần kiểm tra lại trước khi công khai.
-- Tổng số địa điểm: 321. Các tỉnh/thành chưa đạt 8 điểm do loại ứng viên thiếu căn cứ tọa độ, ảnh hoặc thông tin phù hợp: CBA=7, LCH=5, LSO=4, SLA=6, NAN=7, TNI=6.
-- Số lượng theo mã tỉnh/thành: HN=12, HP=11, QNI=10, BNI=10, HYE=8, NBI=12, PTO=9, TQU=8, CBA=7, LCH=5, LCA=11, TNG=8, DBI=8, LSO=4, SLA=6, THA=10, NAN=7, HTH=8, QTI=11, HUE=12, DNG=12, QNG=8, GLA=12, KHO=12, DLK=11, LDG=12, DNI=9, HCM=12, TNI=6, DTP=10, VLO=8, AGI=12, CTO=12, CMU=8.

SET NAMES utf8mb4;

-- ===== HN | Thành phố Hà Nội | 12 địa điểm =====

-- Chùa Một Cột | Tọa độ: Wikidata Q1186292
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hanoi,_Vietnam_(12041825854).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Một Cột',
       'chua-mot-cot',
       'Phường Ba Đình, Thành phố Hà Nội',
       'Chùa Một Cột là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Ba Đình, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0358845,
       105.8336310,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-mot-cot'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-mot-cot'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/5c/Hanoi%2C_Vietnam_%2812041825854%29.jpg',
       'Hanoi, Vietnam (12041825854).jpg. Tác giả: Clay Gilliland. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-mot-cot'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/5c/Hanoi%2C_Vietnam_%2812041825854%29.jpg'
  );

-- Hoàng thành Thăng Long | Tọa độ: Wikidata Q206219
-- Ảnh: https://commons.wikimedia.org/wiki/File:Main_Gate_-_Citadel_of_Hanoi.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hoàng thành Thăng Long',
       'hoang-thanh-thang-long',
       'Phường Ba Đình, Thành phố Hà Nội',
       'Hoàng thành Thăng Long là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Ba Đình, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0325000,
       105.8397200,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hoang-thanh-thang-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'hoang-thanh-thang-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/70/Main_Gate_-_Citadel_of_Hanoi.jpg',
       'Main Gate - Citadel of Hanoi.jpg. Tác giả: Grenouille vert. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hoang-thanh-thang-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/70/Main_Gate_-_Citadel_of_Hanoi.jpg'
  );

-- Bảo tàng Dân tộc học Việt Nam | Tọa độ: Wikidata Q1048345
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tr%E1%BB%91ng_%C4%90%E1%BB%93ng_building,_Vietnam_Museum_of_Ethnology.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Dân tộc học Việt Nam',
       'bao-tang-dan-toc-hoc-viet-nam',
       'Phường Nghĩa Đô, Thành phố Hà Nội',
       'Bảo tàng Dân tộc học Việt Nam là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Nghĩa Đô, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0405556,
       105.7983333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-dan-toc-hoc-viet-nam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-dan-toc-hoc-viet-nam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6e/Tr%E1%BB%91ng_%C4%90%E1%BB%93ng_building%2C_Vietnam_Museum_of_Ethnology.jpg',
       'Trống Đồng building, Vietnam Museum of Ethnology.jpg. Tác giả: Nam Hy Hoàng Phong. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-dan-toc-hoc-viet-nam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Tr%E1%BB%91ng_%C4%90%E1%BB%93ng_building%2C_Vietnam_Museum_of_Ethnology.jpg'
  );

-- Lăng Chủ tịch Hồ Chí Minh | Tọa độ: Wikidata Q874234
-- Ảnh: https://commons.wikimedia.org/wiki/File:L%C4%83ng_B%C3%A1c_-_NKS.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Lăng Chủ tịch Hồ Chí Minh',
       'lang-chu-tich-ho-chi-minh',
       'Phường Ba Đình, Thành phố Hà Nội',
       'Lăng Chủ tịch Hồ Chí Minh là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Ba Đình, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0366667,
       105.8347222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'lang-chu-tich-ho-chi-minh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'lang-chu-tich-ho-chi-minh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/fd/L%C4%83ng_B%C3%A1c_-_NKS.jpg',
       'Lăng Bác - NKS.jpg. Tác giả: NKSTTSSHNVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'lang-chu-tich-ho-chi-minh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fd/L%C4%83ng_B%C3%A1c_-_NKS.jpg'
  );

-- Chùa Trấn Quốc | Tọa độ: Wikidata Q864770
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Tr%E1%BA%A5n_Qu%E1%BB%91c,_H%C3%A0_N%E1%BB%99i.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Trấn Quốc',
       'chua-tran-quoc',
       'Phường Tây Hồ, Thành phố Hà Nội',
       'Chùa Trấn Quốc là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Tây Hồ, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0479000,
       105.8370000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-tran-quoc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-tran-quoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e5/Ch%C3%B9a_Tr%E1%BA%A5n_Qu%E1%BB%91c%2C_H%C3%A0_N%E1%BB%99i.jpg',
       'Chùa Trấn Quốc, Hà Nội.jpg. Tác giả: Thang Nguyen. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-tran-quoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e5/Ch%C3%B9a_Tr%E1%BA%A5n_Qu%E1%BB%91c%2C_H%C3%A0_N%E1%BB%99i.jpg'
  );

-- Nhà hát Lớn Hà Nội | Tọa độ: Wikidata Q1186043
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hanoi_Opera_House,_24_December_2016.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà hát Lớn Hà Nội',
       'nha-hat-lon-ha-noi',
       'Phường Cửa Nam, Thành phố Hà Nội',
       'Nhà hát Lớn Hà Nội là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Cửa Nam, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0241667,
       105.8577778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-hat-lon-ha-noi'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-hat-lon-ha-noi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/52/Hanoi_Opera_House%2C_24_December_2016.jpg',
       'Hanoi Opera House, 24 December 2016.jpg. Tác giả: xiquinhosilva. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-hat-lon-ha-noi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/52/Hanoi_Opera_House%2C_24_December_2016.jpg'
  );

-- Đền Ngọc Sơn | Tọa độ: Wikidata Q3517494
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BB%95ng_%C4%91%E1%BB%81n_Ng%E1%BB%8Dc_S%C6%A1n.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Ngọc Sơn',
       'den-ngoc-son',
       'Phường Hoàn Kiếm, Thành phố Hà Nội',
       'Đền Ngọc Sơn là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hoàn Kiếm, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0306944,
       105.8523917,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-ngoc-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-ngoc-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/fa/C%E1%BB%95ng_%C4%91%E1%BB%81n_Ng%E1%BB%8Dc_S%C6%A1n.jpg',
       'Cổng đền Ngọc Sơn.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-ngoc-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fa/C%E1%BB%95ng_%C4%91%E1%BB%81n_Ng%E1%BB%8Dc_S%C6%A1n.jpg'
  );

-- Nhà thờ Lớn Hà Nội | Tọa độ: Wikidata Q1923783
-- Ảnh: https://commons.wikimedia.org/wiki/File:St._Joseph%27s_Cathedral_-_50129345872.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Lớn Hà Nội',
       'nha-tho-lon-ha-noi',
       'Phường Hoàn Kiếm, Thành phố Hà Nội',
       'Nhà thờ Lớn Hà Nội là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hoàn Kiếm, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0286000,
       105.8490000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-lon-ha-noi'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-lon-ha-noi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0e/St._Joseph%27s_Cathedral_-_50129345872.jpg',
       'St. Joseph''s Cathedral - 50129345872.jpg. Tác giả: John Ragai. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-lon-ha-noi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0e/St._Joseph%27s_Cathedral_-_50129345872.jpg'
  );

-- Làng cổ Đường Lâm | Tọa độ: Wikidata Q10840980
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%C6%B0%E1%BB%9Dng_L%C3%A2m.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Làng cổ Đường Lâm',
       'lang-co-duong-lam',
       'Phường Sơn Tây, Thành phố Hà Nội',
       'Làng cổ Đường Lâm là địa điểm tham quan văn hóa và đời sống địa phương tại Phường Sơn Tây, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1544444,
       105.4738889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'lang-co-duong-lam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'lang-co-duong-lam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/a2/%C4%90%C6%B0%E1%BB%9Dng_L%C3%A2m.jpg',
       'Đường Lâm.jpg. Tác giả: Bem photography:. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'lang-co-duong-lam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a2/%C4%90%C6%B0%E1%BB%9Dng_L%C3%A2m.jpg'
  );

-- Vườn quốc gia Ba Vì | Tọa độ: Wikidata Q1134517
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ba_V%C3%AC_National_Park,_foggy_road.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Ba Vì',
       'vuon-quoc-gia-ba-vi',
       'Xã Ba Vì, Thành phố Hà Nội',
       'Vườn quốc gia Ba Vì là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Ba Vì, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0780556,
       105.3583333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-ba-vi'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-ba-vi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/46/Ba_V%C3%AC_National_Park%2C_foggy_road.jpg',
       'Ba Vì National Park, foggy road.jpg. Tác giả: [Tycho] talk , http://shansov.net. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-ba-vi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/46/Ba_V%C3%AC_National_Park%2C_foggy_road.jpg'
  );

-- Chùa Thầy | Tọa độ: Wikidata Q7799949
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Th%E1%BA%A7y_(9411972929).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Thầy',
       'chua-thay',
       'Xã Quốc Oai, Thành phố Hà Nội',
       'Chùa Thầy là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Quốc Oai, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0227300,
       105.6455170,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-thay'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-thay'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/cf/Ch%C3%B9a_Th%E1%BA%A7y_%289411972929%29.jpg',
       'Chùa Thầy (9411972929).jpg. Tác giả: Bem photography:. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-thay'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/cf/Ch%C3%B9a_Th%E1%BA%A7y_%289411972929%29.jpg'
  );

-- Chùa Tây Phương | Tọa độ: Wikidata Q10748567
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_T%C3%A2y_Ph%C6%B0%C6%A1ng_2.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Tây Phương',
       'chua-tay-phuong',
       'Xã Hạ Bằng, Thành phố Hà Nội',
       'Chùa Tây Phương là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Hạ Bằng, Thành phố Hà Nội. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0290090,
       105.5830430,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-tay-phuong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-tay-phuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/cb/Ch%C3%B9a_T%C3%A2y_Ph%C6%B0%C6%A1ng_2.JPG',
       'Chùa Tây Phương 2.JPG. Tác giả: Original uploader was Liftold at vi.wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-tay-phuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/cb/Ch%C3%B9a_T%C3%A2y_Ph%C6%B0%C6%A1ng_2.JPG'
  );

-- ===== HP | Thành phố Hải Phòng | 11 địa điểm =====

-- Nhà hát Lớn Hải Phòng | Tọa độ: Wikidata Q5639462
-- Ảnh: https://commons.wikimedia.org/wiki/File:03-OPERA_HOUSE.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà hát Lớn Hải Phòng',
       'nha-hat-lon-hai-phong',
       'Phường Hồng Bàng, Thành phố Hải Phòng',
       'Nhà hát Lớn Hải Phòng là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Hồng Bàng, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8574100,
       106.6818000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-hat-lon-hai-phong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-hat-lon-hai-phong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0f/03-OPERA_HOUSE.jpg',
       '03-OPERA HOUSE.jpg. Tác giả: HoangTuanAnh. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-hat-lon-hai-phong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0f/03-OPERA_HOUSE.jpg'
  );

-- Vườn quốc gia Cát Bà | Tọa độ: Wikidata Q1537215
-- Ảnh: https://commons.wikimedia.org/wiki/File:Cat_Ba_national_park.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Cát Bà',
       'vuon-quoc-gia-cat-ba',
       'Đặc khu Cát Hải, Thành phố Hải Phòng',
       'Vườn quốc gia Cát Bà là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Đặc khu Cát Hải, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.7950000,
       107.0105556,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-cat-ba'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-cat-ba'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b6/Cat_Ba_national_park.JPG',
       'Cat Ba national park.JPG. Tác giả: Binh Giang. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-cat-ba'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b6/Cat_Ba_national_park.JPG'
  );

-- Vịnh Lan Hạ | Tọa độ: Wikidata Q97162236
-- Ảnh: https://commons.wikimedia.org/wiki/File:Lan_Ha_Bay.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vịnh Lan Hạ',
       'vinh-lan-ha',
       'Đặc khu Cát Hải, Thành phố Hải Phòng',
       'Vịnh Lan Hạ là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Đặc khu Cát Hải, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.7500000,
       107.1166667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vinh-lan-ha'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vinh-lan-ha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/fa/Lan_Ha_Bay.JPG',
       'Lan Ha Bay.JPG. Tác giả: Binh Giang. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vinh-lan-ha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fa/Lan_Ha_Bay.JPG'
  );

-- Khu du lịch Đồ Sơn | Tọa độ: Wikidata Q1068284
-- Ảnh: https://commons.wikimedia.org/wiki/File:Khu_du_l%E1%BB%8Bch_%C4%90%E1%BB%93_S%C6%A1n,_%C4%90%E1%BB%93_S%C6%A1n,_H%E1%BA%A3i_Ph%C3%B2ng,_Vietnam_-_panoramio.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu du lịch Đồ Sơn',
       'khu-du-lich-do-son',
       'Phường Đồ Sơn, Thành phố Hải Phòng',
       'Khu du lịch Đồ Sơn là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Phường Đồ Sơn, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.7136111,
       106.7894444,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-du-lich-do-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('vui-choi', 'check-in')
WHERE d.slug = 'khu-du-lich-do-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d1/Khu_du_l%E1%BB%8Bch_%C4%90%E1%BB%93_S%C6%A1n%2C_%C4%90%E1%BB%93_S%C6%A1n%2C_H%E1%BA%A3i_Ph%C3%B2ng%2C_Vietnam_-_panoramio.jpg',
       'Khu du lịch Đồ Sơn, Đồ Sơn, Hải Phòng, Vietnam - panoramio.jpg. Tác giả: duymanh.do89@gmail.c…. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-du-lich-do-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d1/Khu_du_l%E1%BB%8Bch_%C4%90%E1%BB%93_S%C6%A1n%2C_%C4%90%E1%BB%93_S%C6%A1n%2C_H%E1%BA%A3i_Ph%C3%B2ng%2C_Vietnam_-_panoramio.jpg'
  );

-- Đền Kiếp Bạc | Tọa độ: Wikidata Q10841684
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ki%E1%BA%BFp_B%E1%BA%A1c_temple_in_1904.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Kiếp Bạc',
       'den-kiep-bac',
       'Phường Trần Hưng Đạo, Thành phố Hải Phòng',
       'Đền Kiếp Bạc là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Trần Hưng Đạo, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1513408,
       106.3281372,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-kiep-bac'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-kiep-bac'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ea/Ki%E1%BA%BFp_B%E1%BA%A1c_temple_in_1904.jpg',
       'Kiếp Bạc temple in 1904.jpg. Tác giả: André Salles. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-kiep-bac'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ea/Ki%E1%BA%BFp_B%E1%BA%A1c_temple_in_1904.jpg'
  );

-- Chùa Thanh Mai | Tọa độ: Wikidata Q16481270
-- Ảnh: https://commons.wikimedia.org/wiki/File:Chua_Thanh_Mai_1.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Thanh Mai',
       'chua-thanh-mai',
       'Phường Nguyễn Trãi, Thành phố Hải Phòng',
       'Chùa Thanh Mai là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Nguyễn Trãi, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.2176450,
       106.4632904,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-thanh-mai'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-thanh-mai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/06/Chua_Thanh_Mai_1.jpg',
       'Chua Thanh Mai 1.jpg. Tác giả: Đặng Thái Hoàng. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-thanh-mai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/06/Chua_Thanh_Mai_1.jpg'
  );

-- Văn miếu Mao Điền | Tọa độ: Wikidata Q1532226
-- Ảnh: https://commons.wikimedia.org/wiki/File:V%C4%83n_mi%E1%BA%BFu_Mao_%C4%90i%E1%BB%81n.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Văn miếu Mao Điền',
       'van-mieu-mao-dien',
       'Xã Mao Điền, Thành phố Hải Phòng',
       'Văn miếu Mao Điền là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Mao Điền, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.9350000,
       106.1861110,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'van-mieu-mao-dien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'van-mieu-mao-dien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/82/V%C4%83n_mi%E1%BA%BFu_Mao_%C4%90i%E1%BB%81n.jpg',
       'Văn miếu Mao Điền.jpg. Tác giả: Viethavvh at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'van-mieu-mao-dien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/82/V%C4%83n_mi%E1%BA%BFu_Mao_%C4%90i%E1%BB%81n.jpg'
  );

-- Chùa Côn Sơn | Tọa độ: Wikidata Q10748399
-- Ảnh: https://commons.wikimedia.org/wiki/File:Cong_Chua_Con_Son.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Côn Sơn',
       'chua-con-son',
       'Phường Trần Hưng Đạo, Thành phố Hải Phòng',
       'Chùa Côn Sơn là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Trần Hưng Đạo, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1507646,
       106.3822622,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-con-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-con-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/14/Cong_Chua_Con_Son.JPG',
       'Cong Chua Con Son.JPG. Tác giả: Hoangkid. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-con-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/14/Cong_Chua_Con_Son.JPG'
  );

-- Nhà thờ chính tòa Hải Phòng | Tọa độ: Wikidata Q16480521
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hai_Phong_Cathedral_(2007).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Hải Phòng',
       'nha-tho-chinh-toa-hai-phong',
       'Phường Hồng Bàng, Thành phố Hải Phòng',
       'Nhà thờ chính tòa Hải Phòng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hồng Bàng, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8608056,
       106.6806667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-hai-phong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-hai-phong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/2f/Hai_Phong_Cathedral_%282007%29.jpg',
       'Hai Phong Cathedral (2007).jpg. Tác giả: Qjafcc. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-hai-phong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/2f/Hai_Phong_Cathedral_%282007%29.jpg'
  );

-- Đền Đoan | Tọa độ: Wikidata Q10841733
-- Ảnh: https://commons.wikimedia.org/wiki/File:Cong_den_quan_de_ngu.jpeg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Đoan',
       'den-doan',
       'Xã Ninh Giang, Thành phố Hải Phòng',
       'Đền Đoan là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Ninh Giang, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.7299733,
       106.4003882,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-doan'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-doan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b2/Cong_den_quan_de_ngu.jpeg',
       'Cong den quan de ngu.jpeg. Tác giả: Adwin 508 ( thảo luận ). Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-doan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b2/Cong_den_quan_de_ngu.jpeg'
  );

-- Động Trung Trang | Tọa độ: Wikidata Q125957273
-- Ảnh: https://commons.wikimedia.org/wiki/File:Trung_Trang_Cave,_C%C3%A1t_B%C3%A0_Island,_Vietnam,_20240130_1144_4267.jpg | Giấy phép: https://creativecommons.org/licenses/by/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Động Trung Trang',
       'dong-trung-trang',
       'Đặc khu Cát Hải, Thành phố Hải Phòng',
       'Động Trung Trang là địa điểm tham quan cảnh quan tự nhiên tại Đặc khu Cát Hải, Thành phố Hải Phòng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.7884881,
       106.9978539,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dong-trung-trang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dong-trung-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3b/Trung_Trang_Cave%2C_C%C3%A1t_B%C3%A0_Island%2C_Vietnam%2C_20240130_1144_4267.jpg',
       'Trung Trang Cave, Cát Bà Island, Vietnam, 20240130 1144 4267.jpg. Tác giả: Jakub Hałun. Giấy phép: CC BY 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dong-trung-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3b/Trung_Trang_Cave%2C_C%C3%A1t_B%C3%A0_Island%2C_Vietnam%2C_20240130_1144_4267.jpg'
  );

-- ===== QNI | Tỉnh Quảng Ninh | 10 địa điểm =====

-- Đảo Cô Tô | Tọa độ: Wikidata Q10751934
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C3%82u_c%E1%BA%A3ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đảo Cô Tô',
       'dao-co-to',
       'Đặc khu Cô Tô, Tỉnh Quảng Ninh',
       'Đảo Cô Tô là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Đặc khu Cô Tô, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.9472222,
       107.6980556,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dao-co-to'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dao-co-to'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/16/%C3%82u_c%E1%BA%A3ng.jpg',
       'Âu cảng.jpg. Tác giả: Phuotcafe. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dao-co-to'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/16/%C3%82u_c%E1%BA%A3ng.jpg'
  );

-- Đảo Quan Lạn | Tọa độ: Wikidata Q32039061
-- Ảnh: https://commons.wikimedia.org/wiki/File:S%C6%A1n_H%C3%A0o_Beach,_Cao_L%C3%B4n_Island,_V%C3%A2n_%C4%90%E1%BB%93n,_Qu%E1%BA%A3ng_Ninh,_Vi%E1%BB%87t_Nam.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đảo Quan Lạn',
       'dao-quan-lan',
       'Đặc khu Vân Đồn, Tỉnh Quảng Ninh',
       'Đảo Quan Lạn là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Đặc khu Vân Đồn, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8843046,
       107.5143937,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dao-quan-lan'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dao-quan-lan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/23/S%C6%A1n_H%C3%A0o_Beach%2C_Cao_L%C3%B4n_Island%2C_V%C3%A2n_%C4%90%E1%BB%93n%2C_Qu%E1%BA%A3ng_Ninh%2C_Vi%E1%BB%87t_Nam.jpg',
       'Sơn Hào Beach, Cao Lôn Island, Vân Đồn, Quảng Ninh, Việt Nam.jpg. Tác giả: Phó Nháy. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'dao-quan-lan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/23/S%C6%A1n_H%C3%A0o_Beach%2C_Cao_L%C3%B4n_Island%2C_V%C3%A2n_%C4%90%E1%BB%93n%2C_Qu%E1%BA%A3ng_Ninh%2C_Vi%E1%BB%87t_Nam.jpg'
  );

-- Động Thiên Cung | Tọa độ: Wikidata Q142404305
-- Ảnh: https://commons.wikimedia.org/wiki/File:Thien_Cung.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Động Thiên Cung',
       'dong-thien-cung',
       'Phường Hạ Long, Tỉnh Quảng Ninh',
       'Động Thiên Cung là địa điểm tham quan cảnh quan tự nhiên tại Phường Hạ Long, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8733000,
       107.0750000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dong-thien-cung'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dong-thien-cung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9a/Thien_Cung.jpg',
       'Thien Cung.jpg. Tác giả: Erik A. Drabløs. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dong-thien-cung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9a/Thien_Cung.jpg'
  );

-- Hang Sửng Sốt | Tọa độ: Wikidata Q10765376
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hang_S%E1%BB%ADng_S%E1%BB%91t_3.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hang Sửng Sốt',
       'hang-sung-sot',
       'Phường Hạ Long, Tỉnh Quảng Ninh',
       'Hang Sửng Sốt là địa điểm tham quan cảnh quan tự nhiên tại Phường Hạ Long, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8444100,
       107.0914400,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hang-sung-sot'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'hang-sung-sot'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6a/Hang_S%E1%BB%ADng_S%E1%BB%91t_3.jpg',
       'Hang Sửng Sốt 3.jpg. Tác giả: Mike Colvin from Manchester, UK. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hang-sung-sot'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6a/Hang_S%E1%BB%ADng_S%E1%BB%91t_3.jpg'
  );

-- Đảo Ti Tốp | Tọa độ: Wikidata Q16481033
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ti_Top_Island_(3695252608).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đảo Ti Tốp',
       'dao-ti-top',
       'Phường Hạ Long, Tỉnh Quảng Ninh',
       'Đảo Ti Tốp là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Phường Hạ Long, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8590000,
       107.0801400,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dao-ti-top'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dao-ti-top'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3f/Ti_Top_Island_%283695252608%29.jpg',
       'Ti Top Island (3695252608).jpg. Tác giả: Greg Willis from Denver, CO, usa. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dao-ti-top'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3f/Ti_Top_Island_%283695252608%29.jpg'
  );

-- Đền Cửa Ông | Tọa độ: Wikidata Q10841674
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BB%ADa_%C3%94ng_Temple_2017.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Cửa Ông',
       'den-cua-ong',
       'Phường Cửa Ông, Tỉnh Quảng Ninh',
       'Đền Cửa Ông là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Cửa Ông, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0270000,
       107.3700000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-cua-ong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-cua-ong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/4c/C%E1%BB%ADa_%C3%94ng_Temple_2017.jpg',
       'Cửa Ông Temple 2017.jpg. Tác giả: Hoangkid. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-cua-ong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/4c/C%E1%BB%ADa_%C3%94ng_Temple_2017.jpg'
  );

-- Bảo tàng Quảng Ninh | Tọa độ: Wikidata Q112182634
-- Ảnh: https://commons.wikimedia.org/wiki/File:Quang_Ninh_Museum_facade_1.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Quảng Ninh',
       'bao-tang-quang-ninh',
       'Phường Hồng Gai, Tỉnh Quảng Ninh',
       'Bảo tàng Quảng Ninh là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Hồng Gai, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.9487653,
       107.0974892,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-quang-ninh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-quang-ninh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f1/Quang_Ninh_Museum_facade_1.jpg',
       'Quang Ninh Museum facade 1.jpg. Tác giả: Hoangkid. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-quang-ninh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f1/Quang_Ninh_Museum_facade_1.jpg'
  );

-- Vịnh Bái Tử Long | Tọa độ: Wikidata Q3895700; tọa độ tham chiếu vùng vịnh
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%C3%A1i_T%E1%BB%AD_Long.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vịnh Bái Tử Long',
       'vinh-bai-tu-long',
       'Đặc khu Vân Đồn, Tỉnh Quảng Ninh',
       'Vịnh Bái Tử Long là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Đặc khu Vân Đồn, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0797000,
       107.5665000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vinh-bai-tu-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vinh-bai-tu-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f9/B%C3%A1i_T%E1%BB%AD_Long.jpg',
       'Bái Tử Long.jpg. Tác giả: Viethavvh at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vinh-bai-tu-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f9/B%C3%A1i_T%E1%BB%AD_Long.jpg'
  );

-- Nhà thờ Hòn Gai | Tọa độ: Wikidata Q10800887
-- Ảnh: https://commons.wikimedia.org/wiki/File:M%E1%BA%B7t_ti%E1%BB%81n_v%C3%A0_h%C3%B4ng_nh%C3%A0_th%E1%BB%9D_H%C3%B2n_Gai.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Hòn Gai',
       'nha-tho-hon-gai',
       'Phường Hồng Gai, Tỉnh Quảng Ninh',
       'Nhà thờ Hòn Gai là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hồng Gai, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.9532493,
       107.0824159,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-hon-gai'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-hon-gai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1e/M%E1%BA%B7t_ti%E1%BB%81n_v%C3%A0_h%C3%B4ng_nh%C3%A0_th%E1%BB%9D_H%C3%B2n_Gai.jpg',
       'Mặt tiền và hông nhà thờ Hòn Gai.jpg. Tác giả: Northern Vietnam. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-hon-gai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1e/M%E1%BA%B7t_ti%E1%BB%81n_v%C3%A0_h%C3%B4ng_nh%C3%A0_th%E1%BB%9D_H%C3%B2n_Gai.jpg'
  );

-- Chùa Ba Vàng | Tọa độ: OpenStreetMap way/500948968
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Ba_V%C3%A0ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Ba Vàng',
       'chua-ba-vang',
       'Phường Uông Bí, Tỉnh Quảng Ninh',
       'Chùa Ba Vàng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Uông Bí, Tỉnh Quảng Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0685509,
       106.7642261,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-ba-vang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-ba-vang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0c/Ch%C3%B9a_Ba_V%C3%A0ng.jpg',
       'Chùa Ba Vàng.jpg. Tác giả: Nghien87. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-ba-vang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0c/Ch%C3%B9a_Ba_V%C3%A0ng.jpg'
  );

-- ===== BNI | Tỉnh Bắc Ninh | 10 địa điểm =====

-- Chùa Dâu | Tọa độ: Wikidata Q2857598
-- Ảnh: https://commons.wikimedia.org/wiki/File:Dau_pagoda.jpg | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Dâu',
       'chua-dau',
       'Phường Trí Quả, Tỉnh Bắc Ninh',
       'Chùa Dâu là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Trí Quả, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0371880,
       106.0416160,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-dau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-dau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/bd/Dau_pagoda.jpg',
       'Dau pagoda.jpg. Tác giả: Chitto. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-dau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bd/Dau_pagoda.jpg'
  );

-- Chùa Bút Tháp | Tọa độ: Wikidata Q1091048
-- Ảnh: https://commons.wikimedia.org/wiki/File:VN_But_Thap3_tango7174.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Bút Tháp',
       'chua-but-thap',
       'Phường Trí Quả, Tỉnh Bắc Ninh',
       'Chùa Bút Tháp là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Trí Quả, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0608300,
       106.0222000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-but-thap'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-but-thap'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/71/VN_But_Thap3_tango7174.jpg',
       'VN But Thap3 tango7174.jpg. Tác giả: Tango7174. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-but-thap'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/71/VN_But_Thap3_tango7174.jpg'
  );

-- Đền Đô | Tọa độ: Wikidata Q180566
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%81n_%C4%90%C3%B4_%C4%90%C3%ACnh_B%E1%BA%A3ng.jpeg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Đô',
       'den-do',
       'Phường Từ Sơn, Tỉnh Bắc Ninh',
       'Đền Đô là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Từ Sơn, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1071720,
       105.9601980,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-do'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-do'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d0/%C4%90%E1%BB%81n_%C4%90%C3%B4_%C4%90%C3%ACnh_B%E1%BA%A3ng.jpeg',
       'Đền Đô Đình Bảng.jpeg. Tác giả: Truongson78. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-do'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d0/%C4%90%E1%BB%81n_%C4%90%C3%B4_%C4%90%C3%ACnh_B%E1%BA%A3ng.jpeg'
  );

-- Chùa Phật Tích | Tọa độ: Wikidata Q7189921
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tuongphat.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Phật Tích',
       'chua-phat-tich',
       'Xã Phật Tích, Tỉnh Bắc Ninh',
       'Chùa Phật Tích là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Phật Tích, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.0965000,
       106.0244000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-phat-tich'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-phat-tich'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/a3/Tuongphat.jpg',
       'Tuongphat.jpg. Tác giả: Photo taken by vi:User:Casablanca1911 , unknown sculptor(s). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-phat-tich'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a3/Tuongphat.jpg'
  );

-- Chùa Vĩnh Nghiêm (Bắc Giang) | Tọa độ: Wikidata Q10748589
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_V%C4%A9nh_Nghi%C3%AAm_-_Y%C3%AAn_D%C5%A9ng_-_B%E1%BA%AFc_Giang_-_panoramio_(24).jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Vĩnh Nghiêm (Bắc Giang)',
       'chua-vinh-nghiem-bac-giang',
       'Phường Tân An, Tỉnh Bắc Ninh',
       'Chùa Vĩnh Nghiêm (Bắc Giang) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Tân An, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.2142991,
       106.3244658,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-vinh-nghiem-bac-giang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-vinh-nghiem-bac-giang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c8/Ch%C3%B9a_V%C4%A9nh_Nghi%C3%AAm_-_Y%C3%AAn_D%C5%A9ng_-_B%E1%BA%AFc_Giang_-_panoramio_%2824%29.jpg',
       'Chùa Vĩnh Nghiêm - Yên Dũng - Bắc Giang - panoramio (24).jpg. Tác giả: ngocchat1014. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-vinh-nghiem-bac-giang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c8/Ch%C3%B9a_V%C4%A9nh_Nghi%C3%AAm_-_Y%C3%AAn_D%C5%A9ng_-_B%E1%BA%AFc_Giang_-_panoramio_%2824%29.jpg'
  );

-- Chùa Bổ Đà | Tọa độ: Wikidata Q10748387
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_B%E1%BB%95_%C4%90%C3%A0.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Bổ Đà',
       'chua-bo-da',
       'Phường Vân Hà, Tỉnh Bắc Ninh',
       'Chùa Bổ Đà là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Vân Hà, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.2425000,
       106.0522222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-bo-da'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-bo-da'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b4/Ch%C3%B9a_B%E1%BB%95_%C4%90%C3%A0.jpg',
       'Chùa Bổ Đà.jpg. Tác giả: BFDI21O. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-bo-da'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b4/Ch%C3%B9a_B%E1%BB%95_%C4%90%C3%A0.jpg'
  );

-- Chùa Hàm Long | Tọa độ: Wikidata Q66092478
-- Ảnh: https://commons.wikimedia.org/wiki/File:Khu_v%C6%B0%E1%BB%9Dn_th%C3%A1p_2.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Hàm Long',
       'chua-ham-long',
       'Phường Nam Sơn, Tỉnh Bắc Ninh',
       'Chùa Hàm Long là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Nam Sơn, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1454444,
       106.1051944,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-ham-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-ham-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/12/Khu_v%C6%B0%E1%BB%9Dn_th%C3%A1p_2.jpg',
       'Khu vườn tháp 2.jpg. Tác giả: David Tráng. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-ham-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/12/Khu_v%C6%B0%E1%BB%9Dn_th%C3%A1p_2.jpg'
  );

-- Đình Đình Bảng | Tọa độ: Wikidata Q8079932
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%C3%ACnh_B%E1%BA%A3ng_communal_house.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đình Đình Bảng',
       'dinh-dinh-bang',
       'Phường Từ Sơn, Tỉnh Bắc Ninh',
       'Đình Đình Bảng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Từ Sơn, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1083000,
       105.9520000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-dinh-bang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dinh-dinh-bang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/a1/%C4%90%C3%ACnh_B%E1%BA%A3ng_communal_house.JPG',
       'Đình Bảng communal house.JPG. Tác giả: Bình Giang. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-dinh-bang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a1/%C4%90%C3%ACnh_B%E1%BA%A3ng_communal_house.JPG'
  );

-- Chùa Dạm | Tọa độ: Wikidata Q10748407
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_D%E1%BA%A1m1.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Dạm',
       'chua-dam',
       'Phường Nam Sơn, Tỉnh Bắc Ninh',
       'Chùa Dạm là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Nam Sơn, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1445096,
       106.1022334,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-dam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-dam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/a4/Ch%C3%B9a_D%E1%BA%A1m1.JPG',
       'Chùa Dạm1.JPG. Tác giả: Hoangvantoanajc. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-dam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a4/Ch%C3%B9a_D%E1%BA%A1m1.JPG'
  );

-- Nhà thờ chính tòa Bắc Ninh | Tọa độ: Wikidata Q16480508
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_Th%E1%BB%9D_Ch%C3%ADnh_T%C3%B2a_B%E1%BA%AFc_Ninh.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Bắc Ninh',
       'nha-tho-chinh-toa-bac-ninh',
       'Phường Kinh Bắc, Tỉnh Bắc Ninh',
       'Nhà thờ chính tòa Bắc Ninh là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Kinh Bắc, Tỉnh Bắc Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1801900,
       106.0623100,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-bac-ninh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-bac-ninh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/29/Nh%C3%A0_Th%E1%BB%9D_Ch%C3%ADnh_T%C3%B2a_B%E1%BA%AFc_Ninh.jpg',
       'Nhà Thờ Chính Tòa Bắc Ninh.jpg. Tác giả: vi:Bùi Thế Tâm. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-bac-ninh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/29/Nh%C3%A0_Th%E1%BB%9D_Ch%C3%ADnh_T%C3%B2a_B%E1%BA%AFc_Ninh.jpg'
  );

-- ===== HYE | Tỉnh Hưng Yên | 8 địa điểm =====

-- Văn miếu Xích Đằng | Tọa độ: Wikidata Q7698740
-- Ảnh: https://commons.wikimedia.org/wiki/File:V%C4%83n_mi%E1%BA%BFu_X%C3%ADch_%C4%90%E1%BA%B1ng_02.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Văn miếu Xích Đằng',
       'van-mieu-xich-dang',
       'Phường Sơn Nam, Tỉnh Hưng Yên',
       'Văn miếu Xích Đằng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Sơn Nam, Tỉnh Hưng Yên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.6619440,
       106.0488890,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HYE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'van-mieu-xich-dang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'van-mieu-xich-dang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/08/V%C4%83n_mi%E1%BA%BFu_X%C3%ADch_%C4%90%E1%BA%B1ng_02.JPG',
       'Văn miếu Xích Đằng 02.JPG. Tác giả: Nguyễn Thanh Quang. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'van-mieu-xich-dang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/08/V%C4%83n_mi%E1%BA%BFu_X%C3%ADch_%C4%90%E1%BA%B1ng_02.JPG'
  );

-- Đền Trần (Thái Bình) | Tọa độ: Wikidata Q10841707
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%81n_Tr%E1%BA%A7n_Th%C3%A1i_B%C3%ACnh.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Trần (Thái Bình)',
       'den-tran-thai-binh',
       'Xã Long Hưng, Tỉnh Hưng Yên',
       'Đền Trần (Thái Bình) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Long Hưng, Tỉnh Hưng Yên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.6018570,
       106.1436900,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HYE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-tran-thai-binh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-tran-thai-binh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/02/%C4%90%E1%BB%81n_Tr%E1%BA%A7n_Th%C3%A1i_B%C3%ACnh.jpg',
       'Đền Trần Thái Bình.jpg. Tác giả: Kien1980v at Vietnamese Wikipedia. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-tran-thai-binh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/02/%C4%90%E1%BB%81n_Tr%E1%BA%A7n_Th%C3%A1i_B%C3%ACnh.jpg'
  );

-- Nhà thờ Bác Trạch | Tọa độ: Wikidata Q65171300
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nha_tho_bac_trach_9.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Bác Trạch',
       'nha-tho-bac-trach',
       'Xã Tây Tiền Hải, Tỉnh Hưng Yên',
       'Nhà thờ Bác Trạch là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Tây Tiền Hải, Tỉnh Hưng Yên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.3653994,
       106.4772685,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HYE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-bac-trach'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-bac-trach'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d6/Nha_tho_bac_trach_9.jpg',
       'Nha tho bac trach 9.jpg. Tác giả: Dasherbui. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-bac-trach'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d6/Nha_tho_bac_trach_9.jpg'
  );

-- Nhà thờ chính tòa Thái Bình | Tọa độ: Wikidata Q16480550
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nha_tho_chinh_toa_Thai_Binh.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Thái Bình',
       'nha-tho-chinh-toa-thai-binh',
       'Phường Thái Bình, Tỉnh Hưng Yên',
       'Nhà thờ chính tòa Thái Bình là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Thái Bình, Tỉnh Hưng Yên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.4525700,
       106.3440700,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HYE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-thai-binh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-thai-binh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/16/Nha_tho_chinh_toa_Thai_Binh.jpg',
       'Nha tho chinh toa Thai Binh.jpg. Tác giả: Daaé. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-thai-binh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/16/Nha_tho_chinh_toa_Thai_Binh.jpg'
  );

-- Chùa Chuông | Tọa độ: OpenStreetMap way/1286518056
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Chu%C3%B4ng_H%C6%B0ng_Y%C3%AAn.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Chuông',
       'chua-chuong',
       'Phường Phố Hiến, Tỉnh Hưng Yên',
       'Chùa Chuông là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Phố Hiến, Tỉnh Hưng Yên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.6557859,
       106.0504457,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HYE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-chuong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-chuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/2e/Ch%C3%B9a_Chu%C3%B4ng_H%C6%B0ng_Y%C3%AAn.jpg',
       'Chùa Chuông Hưng Yên.jpg. Tác giả: Thu Mơ. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-chuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/2e/Ch%C3%B9a_Chu%C3%B4ng_H%C6%B0ng_Y%C3%AAn.jpg'
  );

-- Chùa Keo (Hưng Yên) | Tọa độ: OpenStreetMap node/4225615789
-- Ảnh: https://commons.wikimedia.org/wiki/File:Chua_Keo.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Keo (Hưng Yên)',
       'chua-keo-hung-yen',
       'Phường Vũ Phúc, Tỉnh Hưng Yên',
       'Chùa Keo (Hưng Yên) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Vũ Phúc, Tỉnh Hưng Yên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.3912788,
       106.3018694,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HYE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-keo-hung-yen'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-keo-hung-yen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/20/Chua_Keo.jpg',
       'Chua Keo.jpg. Tác giả: Daaé. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-keo-hung-yen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/20/Chua_Keo.jpg'
  );

-- Đền Mẫu Phố Hiến | Tọa độ: Thông tư 10/2019/TT-BTNMT, https://vupc.mae.gov.vn/Data/files/10-2019-tt-btnmt.pdf
-- Ảnh: https://commons.wikimedia.org/wiki/File:TONKIN_-_Hung-Yen_-_Pagode_(Den_Mau).jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Mẫu Phố Hiến',
       'den-mau-pho-hien',
       'Phường Phố Hiến, Tỉnh Hưng Yên',
       'Đền Mẫu Phố Hiến là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Phố Hiến, Tỉnh Hưng Yên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.6455556,
       106.0525000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HYE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-mau-pho-hien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-mau-pho-hien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ee/TONKIN_-_Hung-Yen_-_Pagode_%28Den_Mau%29.jpg',
       'TONKIN - Hung-Yen - Pagode (Den Mau).jpg. Tác giả: Pierre Dieulefils (1862–1937). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-mau-pho-hien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ee/TONKIN_-_Hung-Yen_-_Pagode_%28Den_Mau%29.jpg'
  );

-- Đền Đa Hòa | Tọa độ: Thông tư 10/2019/TT-BTNMT, https://vupc.mae.gov.vn/Data/files/10-2019-tt-btnmt.pdf
-- Ảnh: https://commons.wikimedia.org/wiki/File:Den_Da_Hoa_(Den_Chu_Dong_Tu_-_Tien_Dung).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Đa Hòa',
       'den-da-hoa',
       'Xã Mễ Sở, Tỉnh Hưng Yên',
       'Đền Đa Hòa là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Mễ Sở, Tỉnh Hưng Yên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8813889,
       105.9263889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HYE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-da-hoa'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-da-hoa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/bd/Den_Da_Hoa_%28Den_Chu_Dong_Tu_-_Tien_Dung%29.jpg',
       'Den Da Hoa (Den Chu Dong Tu - Tien Dung).jpg. Tác giả: Wkpd.donhat89. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-da-hoa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bd/Den_Da_Hoa_%28Den_Chu_Dong_Tu_-_Tien_Dung%29.jpg'
  );

-- ===== NBI | Tỉnh Ninh Bình | 12 địa điểm =====

-- Tam Cốc – Bích Động | Tọa độ: Wikidata Q1406000
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tam_Coc_by_Tuan_Mai_%22007%22_(8888350545).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tam Cốc – Bích Động',
       'tam-coc-bich-dong',
       'Phường Nam Hoa Lư, Tỉnh Ninh Bình',
       'Tam Cốc – Bích Động là địa điểm tham quan cảnh quan và thiên nhiên tại Phường Nam Hoa Lư, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.2185000,
       105.9160000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'tam-coc-bich-dong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'tam-coc-bich-dong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3c/Tam_Coc_by_Tuan_Mai_%22007%22_%288888350545%29.jpg',
       'Tam Coc by Tuan Mai "007" (8888350545).jpg. Tác giả: Tuan Mai. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'tam-coc-bich-dong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3c/Tam_Coc_by_Tuan_Mai_%22007%22_%288888350545%29.jpg'
  );

-- Cố đô Hoa Lư | Tọa độ: Wikidata Q2421186
-- Ảnh: https://commons.wikimedia.org/wiki/File:Codohoalu2010k1.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cố đô Hoa Lư',
       'co-do-hoa-lu',
       'Phường Hoa Lư, Tỉnh Ninh Bình',
       'Cố đô Hoa Lư là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Hoa Lư, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.2552778,
       105.9541667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'co-do-hoa-lu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'co-do-hoa-lu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/be/Codohoalu2010k1.jpg',
       'Codohoalu2010k1.jpg. Tác giả: Kien1980v at Vietnamese Wikipedia. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'co-do-hoa-lu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/be/Codohoalu2010k1.jpg'
  );

-- Chùa Bái Đính | Tọa độ: Wikidata Q3360468
-- Ảnh: https://commons.wikimedia.org/wiki/File:Chua_Bai_Dinh_X8.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Bái Đính',
       'chua-bai-dinh',
       'Phường Tây Hoa Lư, Tỉnh Ninh Bình',
       'Chùa Bái Đính là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Tây Hoa Lư, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.2769444,
       105.8627778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-bai-dinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-bai-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b2/Chua_Bai_Dinh_X8.JPG',
       'Chua Bai Dinh X8.JPG. Tác giả: Kien1980v ( thảo luận ) 01:40, ngày 3 tháng 9 năm 2017 (UTC). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-bai-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b2/Chua_Bai_Dinh_X8.JPG'
  );

-- Vườn quốc gia Cúc Phương | Tọa độ: Wikidata Q478280
-- Ảnh: https://commons.wikimedia.org/wiki/File:Cuc.Phuong.National.Park.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Cúc Phương',
       'vuon-quoc-gia-cuc-phuong',
       'Tỉnh Ninh Bình',
       'Vườn quốc gia Cúc Phương là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.3166667,
       105.6083333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-cuc-phuong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-cuc-phuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/ba/Cuc.Phuong.National.Park.jpg',
       'Cuc.Phuong.National.Park.jpg. Tác giả: No machine-readable author provided. Ravikiran r assumed (based on copyright claims).. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-cuc-phuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/ba/Cuc.Phuong.National.Park.jpg'
  );

-- Khu bảo tồn thiên nhiên Vân Long | Tọa độ: Wikidata Q105723502
-- Ảnh: https://commons.wikimedia.org/wiki/File:Van_Long_Swamp_(24135913297).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu bảo tồn thiên nhiên Vân Long',
       'khu-bao-ton-thien-nhien-van-long',
       'Xã Gia Vân, Tỉnh Ninh Bình',
       'Khu bảo tồn thiên nhiên Vân Long là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Gia Vân, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.3722222,
       105.8750000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-bao-ton-thien-nhien-van-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'khu-bao-ton-thien-nhien-van-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1e/Van_Long_Swamp_%2824135913297%29.jpg',
       'Van Long Swamp (24135913297).jpg. Tác giả: Hòa Nguyễn. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-bao-ton-thien-nhien-van-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1e/Van_Long_Swamp_%2824135913297%29.jpg'
  );

-- Nhà thờ Phát Diệm | Tọa độ: Wikidata Q782099
-- Ảnh: https://commons.wikimedia.org/wiki/File:Phatdiemk-77.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Phát Diệm',
       'nha-tho-phat-diem',
       'Xã Phát Diệm, Tỉnh Ninh Bình',
       'Nhà thờ Phát Diệm là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Phát Diệm, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.0927778,
       106.0797222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-phat-diem'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-phat-diem'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/07/Phatdiemk-77.jpg',
       'Phatdiemk-77.jpg. Tác giả: Kien1980v at Vietnamese Wikipedia. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-phat-diem'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/07/Phatdiemk-77.jpg'
  );

-- Đền Trần (Nam Định) | Tọa độ: Wikidata Q10841706
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tam_quan_Den_Tran.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Trần (Nam Định)',
       'den-tran-nam-dinh',
       'Phường Nam Định, Tỉnh Ninh Bình',
       'Đền Trần (Nam Định) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Nam Định, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.4568540,
       106.1673060,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-tran-nam-dinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-tran-nam-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d9/Tam_quan_Den_Tran.jpg',
       'Tam quan Den Tran.jpg. Tác giả: Hoangvantoanajc. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-tran-nam-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d9/Tam_quan_Den_Tran.jpg'
  );

-- Chùa Phổ Minh | Tọa độ: Wikidata Q10748515
-- Ảnh: https://commons.wikimedia.org/wiki/File:Pho_Minh_Pagoda_during_festival_-_Th%C3%A1p_Ph%E1%BB%95_Minh_m%C3%B9a_l%E1%BB%85_h%E1%BB%99i_001.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Phổ Minh',
       'chua-pho-minh',
       'Phường Nam Định, Tỉnh Ninh Bình',
       'Chùa Phổ Minh là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Nam Định, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.4544444,
       106.1633333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-pho-minh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-pho-minh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/08/Pho_Minh_Pagoda_during_festival_-_Th%C3%A1p_Ph%E1%BB%95_Minh_m%C3%B9a_l%E1%BB%85_h%E1%BB%99i_001.jpg',
       'Pho Minh Pagoda during festival - Tháp Phổ Minh mùa lễ hội 001.jpg. Tác giả: I Love Triệu Đà. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-pho-minh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/08/Pho_Minh_Pagoda_during_festival_-_Th%C3%A1p_Ph%E1%BB%95_Minh_m%C3%B9a_l%E1%BB%85_h%E1%BB%99i_001.jpg'
  );

-- Đền Trần Thương | Tọa độ: Wikidata Q10841708
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%81n_Tr%E1%BA%A7n_Th%C6%B0%C6%A1ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Trần Thương',
       'den-tran-thuong',
       'Xã Trần Thương, Tỉnh Ninh Bình',
       'Đền Trần Thương là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Trần Thương, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.5761573,
       106.1037476,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-tran-thuong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-tran-thuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b0/%C4%90%E1%BB%81n_Tr%E1%BA%A7n_Th%C6%B0%C6%A1ng.jpg',
       'Đền Trần Thương.jpg. Tác giả: Suaql4a. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-tran-thuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b0/%C4%90%E1%BB%81n_Tr%E1%BA%A7n_Th%C6%B0%C6%A1ng.jpg'
  );

-- Vườn quốc gia Xuân Thủy | Tọa độ: Wikidata Q1583627
-- Ảnh: https://commons.wikimedia.org/wiki/File:Landscape_Xuan_Thuy_National_Park.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Xuân Thủy',
       'vuon-quoc-gia-xuan-thuy',
       'Xã Giao Hòa, Tỉnh Ninh Bình',
       'Vườn quốc gia Xuân Thủy là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Giao Hòa, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.2300000,
       106.5170000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-xuan-thuy'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-xuan-thuy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3f/Landscape_Xuan_Thuy_National_Park.JPG',
       'Landscape Xuan Thuy National Park.JPG. Tác giả: Kristinvafranzi. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-xuan-thuy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3f/Landscape_Xuan_Thuy_National_Park.JPG'
  );

-- Chùa Tam Chúc | Tọa độ: OpenStreetMap way/1346643116
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Tam_Ch%C3%BAc.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Tam Chúc',
       'chua-tam-chuc',
       'Phường Tam Chúc, Tỉnh Ninh Bình',
       'Chùa Tam Chúc là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Tam Chúc, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.5636910,
       105.8041719,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-tam-chuc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-tam-chuc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/30/Ch%C3%B9a_Tam_Ch%C3%BAc.jpg',
       'Chùa Tam Chúc.jpg. Tác giả: BFDI21O. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-tam-chuc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/30/Ch%C3%B9a_Tam_Ch%C3%BAc.jpg'
  );

-- Đền Vua Đinh Tiên Hoàng | Tọa độ: Wikidata Q10841714
-- Ảnh: https://commons.wikimedia.org/wiki/File:Temple_comm%C3%A9moratif_au_roi_Dinh_Tien_Hoang_(Hoa_Lu).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Vua Đinh Tiên Hoàng',
       'den-vua-dinh-tien-hoang',
       'Phường Hoa Lư, Tỉnh Ninh Bình',
       'Đền Vua Đinh Tiên Hoàng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hoa Lư, Tỉnh Ninh Bình. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.2544444,
       105.9197222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-vua-dinh-tien-hoang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-vua-dinh-tien-hoang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/be/Temple_comm%C3%A9moratif_au_roi_Dinh_Tien_Hoang_%28Hoa_Lu%29.jpg',
       'Temple commémoratif au roi Dinh Tien Hoang (Hoa Lu).jpg. Tác giả: Jean-Pierre Dalbéra. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-vua-dinh-tien-hoang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/be/Temple_comm%C3%A9moratif_au_roi_Dinh_Tien_Hoang_%28Hoa_Lu%29.jpg'
  );

-- ===== PTO | Tỉnh Phú Thọ | 9 địa điểm =====

-- Đền Hùng | Tọa độ: Wikidata Q5964889
-- Ảnh: https://commons.wikimedia.org/wiki/File:Mausoleum_of_Hung_King.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Hùng',
       'den-hung',
       'Xã Hy Cương, Tỉnh Phú Thọ',
       'Đền Hùng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Hy Cương, Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3655330,
       105.3246270,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-hung'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-hung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f8/Mausoleum_of_Hung_King.JPG',
       'Mausoleum of Hung King.JPG. Tác giả: Viethavvh at vi.wikipedia. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-hung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f8/Mausoleum_of_Hung_King.JPG'
  );

-- Vườn quốc gia Xuân Sơn | Tọa độ: Wikidata Q1749733
-- Ảnh: https://commons.wikimedia.org/wiki/File:Xuan_Son_3.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Xuân Sơn',
       'vuon-quoc-gia-xuan-son',
       'Xã Xuân Đài, Tỉnh Phú Thọ',
       'Vườn quốc gia Xuân Sơn là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Xuân Đài, Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1500000,
       104.9330000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-xuan-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-xuan-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0d/Xuan_Son_3.jpg',
       'Xuan Son 3.jpg. Tác giả: Viethavvh. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-xuan-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0d/Xuan_Son_3.jpg'
  );

-- Hồ Đại Lải | Tọa độ: Wikidata Q10772071
-- Ảnh: https://commons.wikimedia.org/wiki/File:H%E1%BB%93_%C4%90%E1%BA%A1i_L%E1%BA%A3i.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Đại Lải',
       'ho-dai-lai',
       'Phường Xuân Hòa, Tỉnh Phú Thọ',
       'Hồ Đại Lải là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Phường Xuân Hòa, Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3219444,
       105.7144444,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-dai-lai'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-dai-lai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/43/H%E1%BB%93_%C4%90%E1%BA%A1i_L%E1%BA%A3i.jpg',
       'Hồ Đại Lải.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-dai-lai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/43/H%E1%BB%93_%C4%90%E1%BA%A1i_L%E1%BA%A3i.jpg'
  );

-- Vườn quốc gia Tam Đảo | Tọa độ: Wikidata Q1749057
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tam_Dao_mountain_range.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Tam Đảo',
       'vuon-quoc-gia-tam-dao',
       'Tỉnh Phú Thọ',
       'Vườn quốc gia Tam Đảo là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.5167000,
       105.5500000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-tam-dao'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-tam-dao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/78/Tam_Dao_mountain_range.jpg',
       'Tam Dao mountain range.jpg. Tác giả: Viethavvh. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-tam-dao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/78/Tam_Dao_mountain_range.jpg'
  );

-- Đền Mẫu Âu Cơ | Tọa độ: Wikidata Q10841692
-- Ảnh: https://commons.wikimedia.org/wiki/File:AuCo3_DenChinh.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Mẫu Âu Cơ',
       'den-mau-au-co',
       'Xã Hiền Lương, Tỉnh Phú Thọ',
       'Đền Mẫu Âu Cơ là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Hiền Lương, Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.6033333,
       104.9150000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-mau-au-co'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-mau-au-co'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/da/AuCo3_DenChinh.JPG',
       'AuCo3 DenChinh.JPG. Tác giả: Bùi Thế Tâm. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-mau-au-co'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/da/AuCo3_DenChinh.JPG'
  );

-- Dãy núi Tam Đảo | Tọa độ: Wikidata Q2391091
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tamdao1.jpg | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Dãy núi Tam Đảo',
       'day-nui-tam-dao',
       'Tỉnh Phú Thọ',
       'Dãy núi Tam Đảo là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.5333333,
       105.5833333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'day-nui-tam-dao'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'day-nui-tam-dao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/79/Tamdao1.jpg',
       'Tamdao1.jpg. Tác giả: Tò Mò at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'day-nui-tam-dao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/79/Tamdao1.jpg'
  );

-- Thiền viện Trúc Lâm Tây Thiên | Tọa độ: OpenStreetMap node/1758562897
-- Ảnh: https://commons.wikimedia.org/wiki/File:Zen_Monastery_Truc_Lam_Tay_Thien.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thiền viện Trúc Lâm Tây Thiên',
       'thien-vien-truc-lam-tay-thien',
       'Xã Đại Đình, Tỉnh Phú Thọ',
       'Thiền viện Trúc Lâm Tây Thiên là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Đại Đình, Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.4661928,
       105.5862312,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thien-vien-truc-lam-tay-thien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thien-vien-truc-lam-tay-thien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c7/Zen_Monastery_Truc_Lam_Tay_Thien.JPG',
       'Zen Monastery Truc Lam Tay Thien.JPG. Tác giả: Phó Nháy. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'thien-vien-truc-lam-tay-thien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c7/Zen_Monastery_Truc_Lam_Tay_Thien.JPG'
  );

-- Nhà máy thủy điện Hòa Bình | Tọa độ: OpenStreetMap node/12199322912
-- Ảnh: https://commons.wikimedia.org/wiki/File:H%C3%B2a_B%C3%ACnh_Dam.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà máy thủy điện Hòa Bình',
       'nha-may-thuy-dien-hoa-binh',
       'Phường Hòa Bình, Tỉnh Phú Thọ',
       'Nhà máy thủy điện Hòa Bình là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Phường Hòa Bình, Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8120749,
       105.3230846,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-may-thuy-dien-hoa-binh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-may-thuy-dien-hoa-binh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/70/H%C3%B2a_B%C3%ACnh_Dam.JPG',
       'Hòa Bình Dam.JPG. Tác giả: [Tycho]. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-may-thuy-dien-hoa-binh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/70/H%C3%B2a_B%C3%ACnh_Dam.JPG'
  );

-- Tháp Bình Sơn | Tọa độ: Danh mục địa danh tỉnh Vĩnh Phúc, https://vupc.mae.gov.vn/Data/files/phu%20luc%20dia%20danh%20vinh%20phuc.pdf
-- Ảnh: https://commons.wikimedia.org/wiki/File:Binh_Son_tower_2.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Bình Sơn',
       'thap-binh-son',
       'Xã Tam Sơn, Tỉnh Phú Thọ',
       'Tháp Bình Sơn là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Tam Sơn, Tỉnh Phú Thọ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.4202778,
       105.4050000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'PTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-binh-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-binh-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/69/Binh_Son_tower_2.jpg',
       'Binh Son tower 2.jpg. Tác giả: Viethavvh at Vietnamese Wikipedia. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-binh-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/69/Binh_Son_tower_2.jpg'
  );

-- ===== TQU | Tỉnh Tuyên Quang | 8 địa điểm =====

-- Khu di tích Tân Trào | Tọa độ: Wikidata Q10830937
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%C3%A2y_%C4%90a_l%E1%BB%8Bch_s%E1%BB%AD_T%C3%A2n_Tr%C3%A0o.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu di tích Tân Trào',
       'khu-di-tich-tan-trao',
       'Xã Tân Trào, Tỉnh Tuyên Quang',
       'Khu di tích Tân Trào là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Tân Trào, Tỉnh Tuyên Quang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.7772222,
       105.4680556,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TQU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-di-tich-tan-trao'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-di-tich-tan-trao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/11/C%C3%A2y_%C4%90a_l%E1%BB%8Bch_s%E1%BB%AD_T%C3%A2n_Tr%C3%A0o.JPG',
       'Cây Đa lịch sử Tân Trào.JPG. Tác giả: Liftold ( thảo luận ). Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-di-tich-tan-trao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/11/C%C3%A2y_%C4%90a_l%E1%BB%8Bch_s%E1%BB%AD_T%C3%A2n_Tr%C3%A0o.JPG'
  );

-- Dinh thự họ Vương | Tọa độ: Wikidata Q20025461
-- Ảnh: https://commons.wikimedia.org/wiki/File:Dinh_th%E1%BB%B1_vua_M%C3%A8o_h%E1%BB%8D_V%C6%B0%C6%A1ng_-_Vuong%E2%80%99s_Palace,_%C4%90%E1%BB%93ng_V%C4%83n.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Dinh thự họ Vương',
       'dinh-thu-ho-vuong',
       'Xã Sà Phìn, Tỉnh Tuyên Quang',
       'Dinh thự họ Vương là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Sà Phìn, Tỉnh Tuyên Quang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       23.2564920,
       105.2621460,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TQU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-thu-ho-vuong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dinh-thu-ho-vuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3d/Dinh_th%E1%BB%B1_vua_M%C3%A8o_h%E1%BB%8D_V%C6%B0%C6%A1ng_-_Vuong%E2%80%99s_Palace%2C_%C4%90%E1%BB%93ng_V%C4%83n.jpg',
       'Dinh thự vua Mèo họ Vương - Vuong’s Palace, Đồng Văn.jpg. Tác giả: Khánh Hmoong. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-thu-ho-vuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3d/Dinh_th%E1%BB%B1_vua_M%C3%A8o_h%E1%BB%8D_V%C6%B0%C6%A1ng_-_Vuong%E2%80%99s_Palace%2C_%C4%90%E1%BB%93ng_V%C4%83n.jpg'
  );

-- Đèo Mã Pí Lèng | Tọa độ: Wikidata Q6949928
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%C3%A8o_M%C3%A3_P%C3%AC_L%C3%A8ng.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đèo Mã Pí Lèng',
       'deo-ma-pi-leng',
       'Xã Đồng Văn, Tỉnh Tuyên Quang',
       'Đèo Mã Pí Lèng là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Đồng Văn, Tỉnh Tuyên Quang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       23.2400000,
       105.4000000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TQU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'deo-ma-pi-leng'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'deo-ma-pi-leng'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/2f/%C4%90%C3%A8o_M%C3%A3_P%C3%AC_L%C3%A8ng.jpg',
       'Đèo Mã Pì Lèng.jpg. Tác giả: haithanh. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'deo-ma-pi-leng'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/2f/%C4%90%C3%A8o_M%C3%A3_P%C3%AC_L%C3%A8ng.jpg'
  );

-- Cột cờ Lũng Cú | Tọa độ: Wikidata Q28197259
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BB%99t_c%E1%BB%9D_L%C5%A9ng_C%C3%BA_1.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cột cờ Lũng Cú',
       'cot-co-lung-cu',
       'Xã Lũng Cú, Tỉnh Tuyên Quang',
       'Cột cờ Lũng Cú là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Xã Lũng Cú, Tỉnh Tuyên Quang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       23.3637000,
       105.3162000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TQU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cot-co-lung-cu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'cot-co-lung-cu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/17/C%E1%BB%99t_c%E1%BB%9D_L%C5%A9ng_C%C3%BA_1.jpg',
       'Cột cờ Lũng Cú 1.jpg. Tác giả: BFDI21O. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cot-co-lung-cu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/17/C%E1%BB%99t_c%E1%BB%9D_L%C5%A9ng_C%C3%BA_1.jpg'
  );

-- Sông Nho Quế | Tọa độ: Wikidata Q10822920
-- Ảnh: https://commons.wikimedia.org/wiki/File:S%C3%B4ng_Nho_Qu%E1%BA%BF_2022_-_NKS.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Sông Nho Quế',
       'song-nho-que',
       'Xã Lũng Cú, Tỉnh Tuyên Quang',
       'Sông Nho Quế là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Lũng Cú, Tỉnh Tuyên Quang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       23.3916700,
       105.3238900,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TQU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'song-nho-que'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'song-nho-que'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c3/S%C3%B4ng_Nho_Qu%E1%BA%BF_2022_-_NKS.jpg',
       'Sông Nho Quế 2022 - NKS.jpg. Tác giả: NKSTTSSHNVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'song-nho-que'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c3/S%C3%B4ng_Nho_Qu%E1%BA%BF_2022_-_NKS.jpg'
  );

-- Phố cổ Đồng Văn | Tọa độ: Wikidata Q10807157
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ph%E1%BB%97_C%E1%BB%95.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Phố cổ Đồng Văn',
       'pho-co-dong-van',
       'Xã Đồng Văn, Tỉnh Tuyên Quang',
       'Phố cổ Đồng Văn là địa điểm tham quan văn hóa và đời sống địa phương tại Xã Đồng Văn, Tỉnh Tuyên Quang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       23.2817778,
       105.3598944,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TQU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'pho-co-dong-van'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'pho-co-dong-van'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/36/Ph%E1%BB%97_C%E1%BB%95.jpg',
       'Phỗ Cổ.jpg. Tác giả: Khoitran1957. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'pho-co-dong-van'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/36/Ph%E1%BB%97_C%E1%BB%95.jpg'
  );

-- Hang Lùng Khúy | Tọa độ: Wikidata Q61130932
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%99ng_L%C3%B9ng_Kh%C3%BAy_(47694355042).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hang Lùng Khúy',
       'hang-lung-khuy',
       'Xã Cán Tỷ, Tỉnh Tuyên Quang',
       'Hang Lùng Khúy là địa điểm tham quan cảnh quan tự nhiên tại Xã Cán Tỷ, Tỉnh Tuyên Quang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       23.0787737,
       105.0199186,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TQU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hang-lung-khuy'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'hang-lung-khuy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/40/%C4%90%E1%BB%99ng_L%C3%B9ng_Kh%C3%BAy_%2847694355042%29.jpg',
       'Động Lùng Khúy (47694355042).jpg. Tác giả: Sketyl none. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hang-lung-khuy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/40/%C4%90%E1%BB%99ng_L%C3%B9ng_Kh%C3%BAy_%2847694355042%29.jpg'
  );

-- Thành cổ Tuyên Quang | Tọa độ: Wikidata Q10825610
-- Ảnh: https://commons.wikimedia.org/wiki/File:M%E1%BB%99t_c%E1%BB%95ng_th%C3%A0nh_Tuy%C3%AAn_Quang.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thành cổ Tuyên Quang',
       'thanh-co-tuyen-quang',
       'Phường Minh Xuân, Tỉnh Tuyên Quang',
       'Thành cổ Tuyên Quang là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Minh Xuân, Tỉnh Tuyên Quang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.8192350,
       105.2149910,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TQU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thanh-co-tuyen-quang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thanh-co-tuyen-quang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/72/M%E1%BB%99t_c%E1%BB%95ng_th%C3%A0nh_Tuy%C3%AAn_Quang.jpg',
       'Một cổng thành Tuyên Quang.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thanh-co-tuyen-quang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/72/M%E1%BB%99t_c%E1%BB%95ng_th%C3%A0nh_Tuy%C3%AAn_Quang.jpg'
  );

-- ===== CBA | Tỉnh Cao Bằng | 7 địa điểm =====

-- Thác Bản Giốc | Tọa độ: OpenStreetMap node/4759574761
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ban_Gioc_-_Detian_Falls2.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Bản Giốc',
       'thac-ban-gioc',
       'Xã Đàm Thủy, Tỉnh Cao Bằng',
       'Thác Bản Giốc là địa điểm tham quan cảnh quan tự nhiên tại Xã Đàm Thủy, Tỉnh Cao Bằng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.8539003,
       106.7232867,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CBA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-ban-gioc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-ban-gioc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9b/Ban_Gioc_-_Detian_Falls2.jpg',
       'Ban Gioc - Detian Falls2.jpg. Tác giả: jankgo. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-ban-gioc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9b/Ban_Gioc_-_Detian_Falls2.jpg'
  );

-- Động Ngườm Ngao | Tọa độ: Wikidata Q10842294
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%99ng_Ng%C6%B0%E1%BB%9Dm_Ngao.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Động Ngườm Ngao',
       'dong-nguom-ngao',
       'Xã Đàm Thuỷ, Tỉnh Cao Bằng',
       'Động Ngườm Ngao là địa điểm tham quan cảnh quan tự nhiên tại Xã Đàm Thuỷ, Tỉnh Cao Bằng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.8456700,
       106.7056900,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CBA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dong-nguom-ngao'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dong-nguom-ngao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1b/%C4%90%E1%BB%99ng_Ng%C6%B0%E1%BB%9Dm_Ngao.jpg',
       'Động Ngườm Ngao.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dong-nguom-ngao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1b/%C4%90%E1%BB%99ng_Ng%C6%B0%E1%BB%9Dm_Ngao.jpg'
  );

-- Khu di tích Pác Bó | Tọa độ: Wikidata Q7263979
-- Ảnh: https://commons.wikimedia.org/wiki/File:P%C3%A1c_B%C3%B3.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu di tích Pác Bó',
       'khu-di-tich-pac-bo',
       'Xã Trường Hà, Tỉnh Cao Bằng',
       'Khu di tích Pác Bó là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Trường Hà, Tỉnh Cao Bằng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.9780000,
       106.0540000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CBA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-di-tich-pac-bo'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-di-tich-pac-bo'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/03/P%C3%A1c_B%C3%B3.jpg',
       'Pác Bó.jpg. Tác giả: [Tycho] talk , http://shansov.net. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-di-tich-pac-bo'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/03/P%C3%A1c_B%C3%B3.jpg'
  );

-- Vườn quốc gia Phia Oắc – Phia Đén | Tọa độ: Wikidata Q61128002
-- Ảnh: https://commons.wikimedia.org/wiki/File:Rung_suong_mu_Phia_Oac.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Phia Oắc – Phia Đén',
       'vuon-quoc-gia-phia-oac-phia-den',
       'Xã Thành Công, Tỉnh Cao Bằng',
       'Vườn quốc gia Phia Oắc – Phia Đén là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Thành Công, Tỉnh Cao Bằng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.5833333,
       105.8833333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CBA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-phia-oac-phia-den'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-phia-oac-phia-den'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/13/Rung_suong_mu_Phia_Oac.JPG',
       'Rung suong mu Phia Oac.JPG. Tác giả: Gió Đông ( thảo luận ). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-phia-oac-phia-den'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/13/Rung_suong_mu_Phia_Oac.JPG'
  );

-- Núi Mắt Thần | Tọa độ: OpenStreetMap node/13162197540
-- Ảnh: https://commons.wikimedia.org/wiki/File:N%C3%BAi_M%E1%BA%AFt_Th%E1%BA%A7n.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Núi Mắt Thần',
       'nui-mat-than',
       'Xã Trà Lĩnh, Tỉnh Cao Bằng',
       'Núi Mắt Thần là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Trà Lĩnh, Tỉnh Cao Bằng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.7782145,
       106.3112857,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CBA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nui-mat-than'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'nui-mat-than'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/55/N%C3%BAi_M%E1%BA%AFt_Th%E1%BA%A7n.jpg',
       'Núi Mắt Thần.jpg. Tác giả: Nông Minh Tuấn. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nui-mat-than'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/55/N%C3%BAi_M%E1%BA%AFt_Th%E1%BA%A7n.jpg'
  );

-- Đỉnh Phja Dạ | Tọa độ: OpenStreetMap node/11612190719
-- Ảnh: https://commons.wikimedia.org/wiki/File:Phja_da_le_phuong_thao_185233697.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đỉnh Phja Dạ',
       'dinh-phja-da',
       'Xã Yên Thổ, Tỉnh Cao Bằng',
       'Đỉnh Phja Dạ là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Yên Thổ, Tỉnh Cao Bằng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.7275849,
       105.5907636,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CBA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-phja-da'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dinh-phja-da'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e7/Phja_da_le_phuong_thao_185233697.jpg',
       'Phja da le phuong thao 185233697.jpg. Tác giả: Lê Phương Thảo. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-phja-da'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e7/Phja_da_le_phuong_thao_185233697.jpg'
  );

-- Hang Cốc Bó | Tọa độ: Wikidata Q109436550
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BB%91c_B%C3%B3.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hang Cốc Bó',
       'hang-coc-bo',
       'Xã Trường Hà, Tỉnh Cao Bằng',
       'Hang Cốc Bó là địa điểm tham quan cảnh quan tự nhiên tại Xã Trường Hà, Tỉnh Cao Bằng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.9873010,
       106.0503710,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CBA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hang-coc-bo'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'hang-coc-bo'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f0/C%E1%BB%91c_B%C3%B3.jpg',
       'Cốc Bó.jpg. Tác giả: [Tycho] talk , http://shansov.net. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hang-coc-bo'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f0/C%E1%BB%91c_B%C3%B3.jpg'
  );

-- ===== LCH | Tỉnh Lai Châu | 5 địa điểm =====

-- Đèo Ô Quy Hồ | Tọa độ: Wikidata Q10840552
-- Ảnh: https://commons.wikimedia.org/wiki/File:O_Quy_Ho_pass.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đèo Ô Quy Hồ',
       'deo-o-quy-ho',
       'Tỉnh Lai Châu',
       'Đèo Ô Quy Hồ là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Tỉnh Lai Châu. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.3533333,
       103.7644444,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'deo-o-quy-ho'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'deo-o-quy-ho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/19/O_Quy_Ho_pass.jpg',
       'O Quy Ho pass.jpg. Tác giả: Kiếm Anh. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'deo-o-quy-ho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/19/O_Quy_Ho_pass.jpg'
  );

-- Đỉnh Pu Ta Leng | Tọa độ: OpenStreetMap node 4095268204; https://dulich.laichau.gov.vn/vi/place/details/putaleng-peak-3; địa điểm thuộc vùng giáp ranh, không khẳng định ranh giới chính xác của điểm GPS
-- Ảnh: https://commons.wikimedia.org/wiki/File:Putaleng_summit.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đỉnh Pu Ta Leng',
       'dinh-pu-ta-leng',
       'Xã Tả Lèng, Tỉnh Lai Châu',
       'Đỉnh Pu Ta Leng là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Tả Lèng, Tỉnh Lai Châu. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.4232000,
       103.6036000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-pu-ta-leng'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dinh-pu-ta-leng'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1d/Putaleng_summit.jpg',
       'Putaleng summit.jpg. Tác giả: NKSTTSSHNVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-pu-ta-leng'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1d/Putaleng_summit.jpg'
  );

-- Đỉnh Pu Si Lung | Tọa độ: OpenStreetMap node/6533337485
-- Ảnh: https://commons.wikimedia.org/wiki/File:Pusilung_summit.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đỉnh Pu Si Lung',
       'dinh-pu-si-lung',
       'Tỉnh Lai Châu',
       'Đỉnh Pu Si Lung là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Tỉnh Lai Châu. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.6263556,
       102.7876761,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-pu-si-lung'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dinh-pu-si-lung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/66/Pusilung_summit.jpg',
       'Pusilung summit.jpg. Tác giả: NKSTTSSHNVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-pu-si-lung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/66/Pusilung_summit.jpg'
  );

-- Đỉnh Bạch Mộc Lương Tử | Tọa độ: Wikidata Q31631548; https://dulich.laichau.gov.vn/vi/place/details/bach-moc-luong-tu-56; địa điểm thuộc vùng giáp ranh, không khẳng định ranh giới chính xác của điểm GPS
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%C3%ACnh_minh_K%E1%BB%B3_Quan_San.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đỉnh Bạch Mộc Lương Tử',
       'dinh-bach-moc-luong-tu',
       'Tỉnh Lai Châu',
       'Đỉnh Bạch Mộc Lương Tử là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Tỉnh Lai Châu. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.5117000,
       103.6525000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-bach-moc-luong-tu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dinh-bach-moc-luong-tu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/63/B%C3%ACnh_minh_K%E1%BB%B3_Quan_San.jpg',
       'Bình minh Kỳ Quan San.jpg. Tác giả: NKSTTSSHNVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-bach-moc-luong-tu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/63/B%C3%ACnh_minh_K%E1%BB%B3_Quan_San.jpg'
  );

-- Vườn quốc gia Hoàng Liên | Tọa độ: Wikidata Q1137913
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hoang_Lien.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.5
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Hoàng Liên',
       'vuon-quoc-gia-hoang-lien',
       'Tỉnh Lai Châu',
       'Vườn quốc gia Hoàng Liên là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Tỉnh Lai Châu. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.3034410,
       103.7751390,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-hoang-lien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-hoang-lien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/72/Hoang_Lien.jpg',
       'Hoang Lien.jpg. Tác giả: Ondřej Žváček. Giấy phép: CC BY 2.5',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-hoang-lien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/72/Hoang_Lien.jpg'
  );

-- ===== LCA | Tỉnh Lào Cai | 11 địa điểm =====

-- Núi Hàm Rồng (Sa Pa) | Tọa độ: Wikidata Q10802029
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nui_Ham_Rong_mua_xuan.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Núi Hàm Rồng (Sa Pa)',
       'nui-ham-rong-sa-pa',
       'Phường Sa Pa, Tỉnh Lào Cai',
       'Núi Hàm Rồng (Sa Pa) là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Phường Sa Pa, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.3329000,
       103.8614000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nui-ham-rong-sa-pa'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'nui-ham-rong-sa-pa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/94/Nui_Ham_Rong_mua_xuan.jpg',
       'Nui Ham Rong mua xuan.jpg. Tác giả: wtpwt. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nui-ham-rong-sa-pa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/94/Nui_Ham_Rong_mua_xuan.jpg'
  );

-- Thác Bạc (Sa Pa) | Tọa độ: Wikidata Q10825637
-- Ảnh: https://commons.wikimedia.org/wiki/File:Thacbac3.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Bạc (Sa Pa)',
       'thac-bac-sa-pa',
       'Phường Sa Pa, Tỉnh Lào Cai',
       'Thác Bạc (Sa Pa) là địa điểm tham quan cảnh quan tự nhiên tại Phường Sa Pa, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.3616260,
       103.7789120,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-bac-sa-pa'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-bac-sa-pa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f8/Thacbac3.jpg',
       'Thacbac3.jpg. Tác giả: Lori_NY. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-bac-sa-pa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f8/Thacbac3.jpg'
  );

-- Bãi đá cổ Sa Pa | Tọa độ: Wikidata Q4361432
-- Ảnh: https://commons.wikimedia.org/wiki/File:An_ancient_engraved_rock_of_Sapa.JPG | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bãi đá cổ Sa Pa',
       'bai-da-co-sa-pa',
       'Xã Tả Van, Tỉnh Lào Cai',
       'Bãi đá cổ Sa Pa là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Xã Tả Van, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.3033290,
       103.8982970,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bai-da-co-sa-pa'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bai-da-co-sa-pa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b6/An_ancient_engraved_rock_of_Sapa.JPG',
       'An ancient engraved rock of Sapa.JPG. Tác giả: Orrmaster. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bai-da-co-sa-pa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b6/An_ancient_engraved_rock_of_Sapa.JPG'
  );

-- Dinh Hoàng A Tưởng | Tọa độ: Wikidata Q109435619
-- Ảnh: https://commons.wikimedia.org/wiki/File:Dinh_Ho%C3%A0ng_A_T%C6%B0%E1%BB%9Fng.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Dinh Hoàng A Tưởng',
       'dinh-hoang-a-tuong',
       'Xã Bắc Hà, Tỉnh Lào Cai',
       'Dinh Hoàng A Tưởng là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Bắc Hà, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.5409900,
       104.2956330,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-hoang-a-tuong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dinh-hoang-a-tuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/48/Dinh_Ho%C3%A0ng_A_T%C6%B0%E1%BB%9Fng.jpg',
       'Dinh Hoàng A Tưởng.jpg. Tác giả: BFDI21O. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-hoang-a-tuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/48/Dinh_Ho%C3%A0ng_A_T%C6%B0%E1%BB%9Fng.jpg'
  );

-- Đèo Khau Phạ | Tọa độ: Wikidata Q6400989
-- Ảnh: https://commons.wikimedia.org/wiki/File:Khau_Ph%E1%BA%A1.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đèo Khau Phạ',
       'deo-khau-pha',
       'Xã Tú Lệ, Tỉnh Lào Cai',
       'Đèo Khau Phạ là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Tú Lệ, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.7750000,
       104.2716670,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'deo-khau-pha'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'deo-khau-pha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9b/Khau_Ph%E1%BA%A1.jpg',
       'Khau Phạ.jpg. Tác giả: Viethavvh. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'deo-khau-pha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9b/Khau_Ph%E1%BA%A1.jpg'
  );

-- Hồ Thác Bà | Tọa độ: Wikidata Q7799842
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A1c_B%C3%A0_Lake.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Thác Bà',
       'ho-thac-ba',
       'Xã Thác Bà, Tỉnh Lào Cai',
       'Hồ Thác Bà là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Thác Bà, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.7275210,
       105.0214950,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-thac-ba'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-thac-ba'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/fd/Th%C3%A1c_B%C3%A0_Lake.jpg',
       'Thác Bà Lake.jpg. Tác giả: Viethavvh. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-thac-ba'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fd/Th%C3%A1c_B%C3%A0_Lake.jpg'
  );

-- Đền Bảo Hà | Tọa độ: Wikidata Q31666335
-- Ảnh: https://commons.wikimedia.org/wiki/File:Bao_Ha_Temple_-_P1380679.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Bảo Hà',
       'den-bao-ha',
       'Xã Bảo Hà, Tỉnh Lào Cai',
       'Đền Bảo Hà là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Bảo Hà, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.1705050,
       104.3525230,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-bao-ha'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-bao-ha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/57/Bao_Ha_Temple_-_P1380679.JPG',
       'Bao Ha Temple - P1380679.JPG. Tác giả: User:Vmenkov. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-bao-ha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/57/Bao_Ha_Temple_-_P1380679.JPG'
  );

-- Thác Tiên Sa (Cát Cát) | Tọa độ: Wikidata Q10825640
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tien_Sa_Waterfall.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Tiên Sa (Cát Cát)',
       'thac-tien-sa-cat-cat',
       'Xã Tả Van, Tỉnh Lào Cai',
       'Thác Tiên Sa (Cát Cát) là địa điểm tham quan cảnh quan tự nhiên tại Xã Tả Van, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.3290580,
       103.8295730,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-tien-sa-cat-cat'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-tien-sa-cat-cat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/a5/Tien_Sa_Waterfall.JPG',
       'Tien Sa Waterfall.JPG. Tác giả: Dragfyre. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-tien-sa-cat-cat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a5/Tien_Sa_Waterfall.JPG'
  );

-- Đền Cấm | Tọa độ: Wikidata Q24957573
-- Ảnh: https://commons.wikimedia.org/wiki/File:2025-02-09_C%E1%BA%A5m_Temple_(%C4%90%E1%BB%81n_C%E1%BA%A5m),_L%C3%A0o_Cai_City,_Vietnam_%E8%80%81%E8%A1%97%E7%A6%81%E7%A5%A0_20.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Cấm',
       'den-cam',
       'Phường Lào Cai, Tỉnh Lào Cai',
       'Đền Cấm là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Lào Cai, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.4952589,
       103.9777066,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-cam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-cam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/70/2025-02-09_C%E1%BA%A5m_Temple_%28%C4%90%E1%BB%81n_C%E1%BA%A5m%29%2C_L%C3%A0o_Cai_City%2C_Vietnam_%E8%80%81%E8%A1%97%E7%A6%81%E7%A5%A0_20.jpg',
       '2025-02-09 Cấm Temple (Đền Cấm), Lào Cai City, Vietnam 老街禁祠 20.jpg. Tác giả: 源義信. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-cam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/70/2025-02-09_C%E1%BA%A5m_Temple_%28%C4%90%E1%BB%81n_C%E1%BA%A5m%29%2C_L%C3%A0o_Cai_City%2C_Vietnam_%E8%80%81%E8%A1%97%E7%A6%81%E7%A5%A0_20.jpg'
  );

-- Nhà thờ đá Sa Pa | Tọa độ: Wikidata Q124156643
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nha_tho_Da_,_Sapa_vietnam_-_panoramio.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ đá Sa Pa',
       'nha-tho-da-sa-pa',
       'Phường Sa Pa, Tỉnh Lào Cai',
       'Nhà thờ đá Sa Pa là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Sa Pa, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.3351148,
       103.8422634,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-da-sa-pa'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-da-sa-pa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/71/Nha_tho_Da_%2C_Sapa_vietnam_-_panoramio.jpg',
       'Nha tho Da , Sapa vietnam - panoramio.jpg. Tác giả: trungydang. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-da-sa-pa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/71/Nha_tho_Da_%2C_Sapa_vietnam_-_panoramio.jpg'
  );

-- Đỉnh Fansipan | Tọa độ: OpenStreetMap node/3989371457
-- Ảnh: https://commons.wikimedia.org/wiki/File:Fansipan_Summit.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0/de/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đỉnh Fansipan',
       'dinh-fansipan',
       'Xã Tả Van, Tỉnh Lào Cai',
       'Đỉnh Fansipan là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Tả Van, Tỉnh Lào Cai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.3066106,
       103.7747781,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LCA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-fansipan'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dinh-fansipan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/04/Fansipan_Summit.jpg',
       'Fansipan Summit.jpg. Tác giả: Isderion ( talk ). Giấy phép: CC BY-SA 3.0 de',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-fansipan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/04/Fansipan_Summit.jpg'
  );

-- ===== TNG | Tỉnh Thái Nguyên | 8 địa điểm =====

-- Hồ Núi Cốc | Tọa độ: Wikidata Q7068798
-- Ảnh: https://commons.wikimedia.org/wiki/File:H%E1%BB%93_N%C3%BAi_C%E1%BB%91c_01.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Núi Cốc',
       'ho-nui-coc',
       'Xã Vạn Phú, Tỉnh Thái Nguyên',
       'Hồ Núi Cốc là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Vạn Phú, Tỉnh Thái Nguyên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.5794444,
       105.6938889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-nui-coc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-nui-coc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/39/H%E1%BB%93_N%C3%BAi_C%E1%BB%91c_01.JPG',
       'Hồ Núi Cốc 01.JPG. Tác giả: Nguyễn Thanh Quang. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-nui-coc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/39/H%E1%BB%93_N%C3%BAi_C%E1%BB%91c_01.JPG'
  );

-- Hồ Ba Bể | Tọa độ: Wikidata Q1328473
-- Ảnh: https://commons.wikimedia.org/wiki/File:Babenp_2007_01_3.jpg | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Ba Bể',
       'ho-ba-be',
       'Xã Ba Bể, Tỉnh Thái Nguyên',
       'Hồ Ba Bể là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Ba Bể, Tỉnh Thái Nguyên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.4052780,
       105.6152780,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-ba-be'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-ba-be'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c5/Babenp_2007_01_3.jpg',
       'Babenp 2007 01 3.jpg. Tác giả: Rolf Müller ( User:Rolfmueller ). Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-ba-be'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c5/Babenp_2007_01_3.jpg'
  );

-- Vườn quốc gia Ba Bể | Tọa độ: Wikidata Q1968747
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ba_Be_Lake_6464.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.5
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Ba Bể',
       'vuon-quoc-gia-ba-be',
       'Xã Ba Bể, Tỉnh Thái Nguyên',
       'Vườn quốc gia Ba Bể là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Ba Bể, Tỉnh Thái Nguyên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.4052778,
       105.6152778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-ba-be'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-ba-be'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/47/Ba_Be_Lake_6464.jpg',
       'Ba Be Lake 6464.jpg. Tác giả: Daniel Vaulot. Giấy phép: CC BY-SA 2.5',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-ba-be'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/47/Ba_Be_Lake_6464.jpg'
  );

-- Thác Đầu Đẳng | Tọa độ: Wikidata Q10825684
-- Ảnh: https://commons.wikimedia.org/wiki/File:SuoiBabe.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Đầu Đẳng',
       'thac-dau-dang',
       'Xã Ba Bể, Tỉnh Thái Nguyên',
       'Thác Đầu Đẳng là địa điểm tham quan cảnh quan tự nhiên tại Xã Ba Bể, Tỉnh Thái Nguyên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.4526000,
       105.5704120,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-dau-dang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-dau-dang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/32/SuoiBabe.jpg',
       'SuoiBabe.jpg. Tác giả: phgaillard2001. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-dau-dang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/32/SuoiBabe.jpg'
  );

-- Đền Đuổm | Tọa độ: OpenStreetMap node/5614527823
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%81n_%C4%90u%E1%BB%95m.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Đuổm',
       'den-duom',
       'Xã Phú Lương, Tỉnh Thái Nguyên',
       'Đền Đuổm là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Phú Lương, Tỉnh Thái Nguyên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.7551172,
       105.7074496,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-duom'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-duom'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/ba/%C4%90%E1%BB%81n_%C4%90u%E1%BB%95m.JPG',
       'Đền Đuổm.JPG. Tác giả: Nguyễn Thanh Quang. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-duom'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/ba/%C4%90%E1%BB%81n_%C4%90u%E1%BB%95m.JPG'
  );

-- Động Puông | Tọa độ: OpenStreetMap node/1888768316
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ba_Be_Lake_-_Puong_cave.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Động Puông',
       'dong-puong',
       'Xã Ba Bể, Tỉnh Thái Nguyên',
       'Động Puông là địa điểm tham quan cảnh quan tự nhiên tại Xã Ba Bể, Tỉnh Thái Nguyên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       22.4624819,
       105.6526969,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dong-puong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dong-puong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b6/Ba_Be_Lake_-_Puong_cave.JPG',
       'Ba Be Lake - Puong cave.JPG. Tác giả: Ba Be National Park. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dong-puong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b6/Ba_Be_Lake_-_Puong_cave.JPG'
  );

-- Bảo tàng Văn hóa các dân tộc Việt Nam | Tọa độ: OpenStreetMap way/1019030795
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%E1%BA%A3o_t%C3%A0ng_v%C4%83n_h%C3%B3a_c%C3%A1c_d%C3%A2n_t%E1%BB%99c_Vi%E1%BB%87t_Nam_-_Th%C3%A1i_Nguy%C3%AAn.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Văn hóa các dân tộc Việt Nam',
       'bao-tang-van-hoa-cac-dan-toc-viet-nam',
       'Phường Phan Đình Phùng, Tỉnh Thái Nguyên',
       'Bảo tàng Văn hóa các dân tộc Việt Nam là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Phan Đình Phùng, Tỉnh Thái Nguyên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.5972260,
       105.8386288,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-van-hoa-cac-dan-toc-viet-nam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-van-hoa-cac-dan-toc-viet-nam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/52/B%E1%BA%A3o_t%C3%A0ng_v%C4%83n_h%C3%B3a_c%C3%A1c_d%C3%A2n_t%E1%BB%99c_Vi%E1%BB%87t_Nam_-_Th%C3%A1i_Nguy%C3%AAn.jpg',
       'Bảo tàng văn hóa các dân tộc Việt Nam - Thái Nguyên.jpg. Tác giả: Khương Việt Hà. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-van-hoa-cac-dan-toc-viet-nam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/52/B%E1%BA%A3o_t%C3%A0ng_v%C4%83n_h%C3%B3a_c%C3%A1c_d%C3%A2n_t%E1%BB%99c_Vi%E1%BB%87t_Nam_-_Th%C3%A1i_Nguy%C3%AAn.jpg'
  );

-- Chùa Hang (Thái Nguyên) | Tọa độ: OpenStreetMap node/369503516
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Hang_-_Kim_S%C6%A1n_T%E1%BB%B1_(Th%C3%A1i_Nguy%C3%AAn).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Hang (Thái Nguyên)',
       'chua-hang-thai-nguyen',
       'Phường Linh Sơn, Tỉnh Thái Nguyên',
       'Chùa Hang (Thái Nguyên) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Linh Sơn, Tỉnh Thái Nguyên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.6242154,
       105.8436651,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-hang-thai-nguyen'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-hang-thai-nguyen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/8c/Ch%C3%B9a_Hang_-_Kim_S%C6%A1n_T%E1%BB%B1_%28Th%C3%A1i_Nguy%C3%AAn%29.jpg',
       'Chùa Hang - Kim Sơn Tự (Thái Nguyên).jpg. Tác giả: GoogleFansVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-hang-thai-nguyen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8c/Ch%C3%B9a_Hang_-_Kim_S%C6%A1n_T%E1%BB%B1_%28Th%C3%A1i_Nguy%C3%AAn%29.jpg'
  );

-- ===== DBI | Tỉnh Điện Biên | 8 địa điểm =====

-- Cánh đồng Mường Thanh | Tọa độ: Wikidata Q6937081
-- Ảnh: https://commons.wikimedia.org/wiki/File:M%C6%B0%E1%BB%9Dng_Thanh_Valley.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cánh đồng Mường Thanh',
       'canh-dong-muong-thanh',
       'Phường Mường Thanh, Tỉnh Điện Biên',
       'Cánh đồng Mường Thanh là địa điểm tham quan cảnh quan và thiên nhiên tại Phường Mường Thanh, Tỉnh Điện Biên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3659670,
       103.0086840,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'canh-dong-muong-thanh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'canh-dong-muong-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e8/M%C6%B0%E1%BB%9Dng_Thanh_Valley.jpg',
       'Mường Thanh Valley.jpg. Tác giả: [Tycho] talk , http://shansov.net. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'canh-dong-muong-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e8/M%C6%B0%E1%BB%9Dng_Thanh_Valley.jpg'
  );

-- Tượng đài Chiến thắng Điện Biên Phủ | Tọa độ: OpenStreetMap node/4275610390
-- Ảnh: https://commons.wikimedia.org/wiki/File:Dien_Bien_Phu,_statue.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tượng đài Chiến thắng Điện Biên Phủ',
       'tuong-dai-chien-thang-dien-bien-phu',
       'Phường Điện Biên Phủ, Tỉnh Điện Biên',
       'Tượng đài Chiến thắng Điện Biên Phủ là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Điện Biên Phủ, Tỉnh Điện Biên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3921057,
       103.0188842,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'tuong-dai-chien-thang-dien-bien-phu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'tuong-dai-chien-thang-dien-bien-phu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/86/Dien_Bien_Phu%2C_statue.jpg',
       'Dien Bien Phu, statue.jpg. Tác giả: Pilip from Hanoi, Vietnam. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'tuong-dai-chien-thang-dien-bien-phu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/86/Dien_Bien_Phu%2C_statue.jpg'
  );

-- Đồi A1 | Tọa độ: OpenStreetMap way/640290256
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90i%E1%BB%87n_Bi%C3%AAn_Ph%E1%BB%A7_banner_A1_hill_war_relics.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đồi A1',
       'doi-a1',
       'Phường Điện Biên Phủ, Tỉnh Điện Biên',
       'Đồi A1 là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Điện Biên Phủ, Tỉnh Điện Biên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3830926,
       103.0176243,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'doi-a1'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'doi-a1'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/cd/%C4%90i%E1%BB%87n_Bi%C3%AAn_Ph%E1%BB%A7_banner_A1_hill_war_relics.jpg',
       'Điện Biên Phủ banner A1 hill war relics.jpg. Tác giả: [Tycho] talk , http://shansov.net. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'doi-a1'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/cd/%C4%90i%E1%BB%87n_Bi%C3%AAn_Ph%E1%BB%A7_banner_A1_hill_war_relics.jpg'
  );

-- Cầu Mường Thanh | Tọa độ: OpenStreetMap way/532688431
-- Ảnh: https://commons.wikimedia.org/wiki/File:Muong_Thanh_Bridge_with_1954_Battle_Monument_-_Dien_Bien_Phu_-_Vietnam_(48159214017).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cầu Mường Thanh',
       'cau-muong-thanh',
       'Phường Điện Biên Phủ, Tỉnh Điện Biên',
       'Cầu Mường Thanh là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Điện Biên Phủ, Tỉnh Điện Biên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3866624,
       103.0118278,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cau-muong-thanh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'cau-muong-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/64/Muong_Thanh_Bridge_with_1954_Battle_Monument_-_Dien_Bien_Phu_-_Vietnam_%2848159214017%29.jpg',
       'Muong Thanh Bridge with 1954 Battle Monument - Dien Bien Phu - Vietnam (48159214017).jpg. Tác giả: Adam Jones from Kelowna, BC, Canada. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cau-muong-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/64/Muong_Thanh_Bridge_with_1954_Battle_Monument_-_Dien_Bien_Phu_-_Vietnam_%2848159214017%29.jpg'
  );

-- Đồi D1 | Tọa độ: OpenStreetMap node/5492241221
-- Ảnh: https://commons.wikimedia.org/wiki/File:Concrete_Sign_for_Hill_D1_-_Near_Victory_Monument_-_Dien_Bien_Phu_-_Vietnam_(48168797266).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đồi D1',
       'doi-d1',
       'Phường Điện Biên Phủ, Tỉnh Điện Biên',
       'Đồi D1 là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Điện Biên Phủ, Tỉnh Điện Biên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3923557,
       103.0166099,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'doi-d1'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'doi-d1'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/4c/Concrete_Sign_for_Hill_D1_-_Near_Victory_Monument_-_Dien_Bien_Phu_-_Vietnam_%2848168797266%29.jpg',
       'Concrete Sign for Hill D1 - Near Victory Monument - Dien Bien Phu - Vietnam (48168797266).jpg. Tác giả: Adam Jones from Kelowna, BC, Canada. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'doi-d1'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/4c/Concrete_Sign_for_Hill_D1_-_Near_Victory_Monument_-_Dien_Bien_Phu_-_Vietnam_%2848168797266%29.jpg'
  );

-- Bảo tàng Chiến thắng lịch sử Điện Biên Phủ | Tọa độ: OpenStreetMap node/3294335517
-- Ảnh: https://commons.wikimedia.org/wiki/File:The_Museum_of_Dien_Bien_Phu_Victory_(front,_2022).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Chiến thắng lịch sử Điện Biên Phủ',
       'bao-tang-chien-thang-lich-su-dien-bien-phu',
       'Phường Điện Biên Phủ, Tỉnh Điện Biên',
       'Bảo tàng Chiến thắng lịch sử Điện Biên Phủ là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Điện Biên Phủ, Tỉnh Điện Biên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3807410,
       103.0151940,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-chien-thang-lich-su-dien-bien-phu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-chien-thang-lich-su-dien-bien-phu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f8/The_Museum_of_Dien_Bien_Phu_Victory_%28front%2C_2022%29.jpg',
       'The Museum of Dien Bien Phu Victory (front, 2022).jpg. Tác giả: Ioe2015. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-chien-thang-lich-su-dien-bien-phu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f8/The_Museum_of_Dien_Bien_Phu_Victory_%28front%2C_2022%29.jpg'
  );

-- Khu di tích Hầm Đờ Cát | Tọa độ: OpenStreetMap way/1204348923
-- Ảnh: https://commons.wikimedia.org/wiki/File:Bunker_of_Colonel_de_Castries_-_Dien_Bien_Phu_-_Vietnam_-_01_(48168749426).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu di tích Hầm Đờ Cát',
       'khu-di-tich-ham-do-cat',
       'Phường Điện Biên Phủ, Tỉnh Điện Biên',
       'Khu di tích Hầm Đờ Cát là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Điện Biên Phủ, Tỉnh Điện Biên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3849998,
       103.0111586,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-di-tich-ham-do-cat'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-di-tich-ham-do-cat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e9/Bunker_of_Colonel_de_Castries_-_Dien_Bien_Phu_-_Vietnam_-_01_%2848168749426%29.jpg',
       'Bunker of Colonel de Castries - Dien Bien Phu - Vietnam - 01 (48168749426).jpg. Tác giả: Adam Jones from Kelowna, BC, Canada. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-di-tich-ham-do-cat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e9/Bunker_of_Colonel_de_Castries_-_Dien_Bien_Phu_-_Vietnam_-_01_%2848168749426%29.jpg'
  );

-- Nghĩa trang liệt sĩ A1 | Tọa độ: OpenStreetMap node/4411037089
-- Ảnh: https://commons.wikimedia.org/wiki/File:Monument_to_Soldiers%27_Families_-_Dien_Bien_Phu_Cemetery_-_Dien_Bien_Phu_-_Vietnam_(48159139261).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nghĩa trang liệt sĩ A1',
       'nghia-trang-liet-si-a1',
       'Phường Điện Biên Phủ, Tỉnh Điện Biên',
       'Nghĩa trang liệt sĩ A1 là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Điện Biên Phủ, Tỉnh Điện Biên. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3810256,
       103.0183281,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DBI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nghia-trang-liet-si-a1'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nghia-trang-liet-si-a1'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/ba/Monument_to_Soldiers%27_Families_-_Dien_Bien_Phu_Cemetery_-_Dien_Bien_Phu_-_Vietnam_%2848159139261%29.jpg',
       'Monument to Soldiers'' Families - Dien Bien Phu Cemetery - Dien Bien Phu - Vietnam (48159139261).jpg. Tác giả: Adam Jones from Kelowna, BC, Canada. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nghia-trang-liet-si-a1'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/ba/Monument_to_Soldiers%27_Families_-_Dien_Bien_Phu_Cemetery_-_Dien_Bien_Phu_-_Vietnam_%2848159139261%29.jpg'
  );

-- ===== LSO | Tỉnh Lạng Sơn | 4 địa điểm =====

-- Động Tam Thanh | Tọa độ: Wikidata Q10748541
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Tam_Thanh.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Động Tam Thanh',
       'dong-tam-thanh',
       'Phường Tam Thanh, Tỉnh Lạng Sơn',
       'Động Tam Thanh là địa điểm tham quan cảnh quan tự nhiên tại Phường Tam Thanh, Tỉnh Lạng Sơn. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.8490930,
       106.7333740,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LSO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dong-tam-thanh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dong-tam-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b0/Ch%C3%B9a_Tam_Thanh.jpg',
       'Chùa Tam Thanh.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dong-tam-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b0/Ch%C3%B9a_Tam_Thanh.jpg'
  );

-- Khu du lịch Mẫu Sơn | Tọa độ: Wikidata Q6922067
-- Ảnh: https://commons.wikimedia.org/wiki/File:Mau_Son.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu du lịch Mẫu Sơn',
       'khu-du-lich-mau-son',
       'Xã Ba Sơn, Tỉnh Lạng Sơn',
       'Khu du lịch Mẫu Sơn là địa điểm tham quan cảnh quan và thiên nhiên tại Xã Ba Sơn, Tỉnh Lạng Sơn. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.8500000,
       106.9666667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LSO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-du-lich-mau-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'khu-du-lich-mau-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d2/Mau_Son.JPG',
       'Mau Son.JPG. Tác giả: Viethavvh at vi.wikipedia. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-du-lich-mau-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d2/Mau_Son.JPG'
  );

-- Nhà thờ chính tòa Lạng Sơn | Tọa độ: Wikidata Q18460002
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_L%E1%BA%A1ng_S%C6%A1n_v%C3%A0_Cao_B%E1%BA%B1ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Lạng Sơn',
       'nha-tho-chinh-toa-lang-son',
       'Phường Lương Văn Tri, Tỉnh Lạng Sơn',
       'Nhà thờ chính tòa Lạng Sơn là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Lương Văn Tri, Tỉnh Lạng Sơn. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.8406398,
       106.7546111,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LSO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-lang-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-lang-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/98/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_L%E1%BA%A1ng_S%C6%A1n_v%C3%A0_Cao_B%E1%BA%B1ng.jpg',
       'Nhà thờ Chính tòa Giáo phận Lạng Sơn và Cao Bằng.jpg. Tác giả: Maynardnguyen. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-lang-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/98/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_L%E1%BA%A1ng_S%C6%A1n_v%C3%A0_Cao_B%E1%BA%B1ng.jpg'
  );

-- Ga Đồng Đăng | Tọa độ: Wikidata Q1109565
-- Ảnh: https://commons.wikimedia.org/wiki/File:Dong_Dang.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Ga Đồng Đăng',
       'ga-dong-dang',
       'Xã Đồng Đăng, Tỉnh Lạng Sơn',
       'Ga Đồng Đăng là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Xã Đồng Đăng, Tỉnh Lạng Sơn. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.9439000,
       106.6970000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LSO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ga-dong-dang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'ga-dong-dang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/8b/Dong_Dang.JPG',
       'Dong Dang.JPG. Tác giả: [Tycho]. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ga-dong-dang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8b/Dong_Dang.JPG'
  );

-- ===== SLA | Tỉnh Sơn La | 6 địa điểm =====

-- Nhà tù Sơn La | Tọa độ: Wikidata Q10800919
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nhatusonla.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà tù Sơn La',
       'nha-tu-son-la',
       'Phường Tô Hiệu, Tỉnh Sơn La',
       'Nhà tù Sơn La là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Tô Hiệu, Tỉnh Sơn La. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3311220,
       103.9054000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'SLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tu-son-la'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tu-son-la'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1e/Nhatusonla.jpg',
       'Nhatusonla.jpg. Tác giả: Thái Nhi at vi.wikipedia. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tu-son-la'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1e/Nhatusonla.jpg'
  );

-- Thác Dải Yếm | Tọa độ: Wikidata Q10825649
-- Ảnh: https://commons.wikimedia.org/wiki/File:Thacdaiyem.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Dải Yếm',
       'thac-dai-yem',
       'Phường Mộc Châu, Tỉnh Sơn La',
       'Thác Dải Yếm là địa điểm tham quan cảnh quan tự nhiên tại Phường Mộc Châu, Tỉnh Sơn La. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8202060,
       104.5910760,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'SLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-dai-yem'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-dai-yem'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e9/Thacdaiyem.jpg',
       'Thacdaiyem.jpg. Tác giả: ePi.Longo. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-dai-yem'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e9/Thacdaiyem.jpg'
  );

-- Tà Xùa (Sơn La) | Tọa độ: Wikidata Q10830265
-- Ảnh: https://commons.wikimedia.org/wiki/File:S%E1%BB%91ng_l%C6%B0ng_kh%E1%BB%A7ng_long_T%C3%A0_X%C3%B9a.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tà Xùa (Sơn La)',
       'ta-xua-son-la',
       'Xã Tà Xùa, Tỉnh Sơn La',
       'Tà Xùa (Sơn La) là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Tà Xùa, Tỉnh Sơn La. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.3269444,
       104.4902778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'SLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ta-xua-son-la'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ta-xua-son-la'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1e/S%E1%BB%91ng_l%C6%B0ng_kh%E1%BB%A7ng_long_T%C3%A0_X%C3%B9a.jpg',
       'Sống lưng khủng long Tà Xùa.jpg. Tác giả: NKSTTSSHNVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ta-xua-son-la'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1e/S%E1%BB%91ng_l%C6%B0ng_kh%E1%BB%A7ng_long_T%C3%A0_X%C3%B9a.jpg'
  );

-- Đồi chè Trái Tim Mộc Châu | Tọa độ: OpenStreetMap; https://en-us.topographic-map.com/map-zfcptj/%C4%90%E1%BB%93i-Ch%C3%A8-Tr%C3%A1i-Tim/
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%93i_Ch%C3%A8_Tr%C3%A1i_Tim_-_M%E1%BB%99c_Ch%C3%A2u.png | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đồi chè Trái Tim Mộc Châu',
       'doi-che-trai-tim-moc-chau',
       'Phường Vân Sơn, Tỉnh Sơn La',
       'Đồi chè Trái Tim Mộc Châu là địa điểm tham quan cảnh quan và thiên nhiên tại Phường Vân Sơn, Tỉnh Sơn La. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.8908700,
       104.6865400,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'SLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'doi-che-trai-tim-moc-chau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('check-in')
WHERE d.slug = 'doi-che-trai-tim-moc-chau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/7b/%C4%90%E1%BB%93i_Ch%C3%A8_Tr%C3%A1i_Tim_-_M%E1%BB%99c_Ch%C3%A2u.png',
       'Đồi Chè Trái Tim - Mộc Châu.png. Tác giả: Motbit. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'doi-che-trai-tim-moc-chau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7b/%C4%90%E1%BB%93i_Ch%C3%A8_Tr%C3%A1i_Tim_-_M%E1%BB%99c_Ch%C3%A2u.png'
  );

-- Cầu Pá Uôn | Tọa độ: Wikidata Q10752394
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BA%A7u_P%C3%A1_U%C3%B4n,_S%C6%A1n_La_Province.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cầu Pá Uôn',
       'cau-pa-uon',
       'Xã Quỳnh Nhai, Tỉnh Sơn La',
       'Cầu Pá Uôn là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Xã Quỳnh Nhai, Tỉnh Sơn La. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.6942610,
       103.6160240,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'SLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cau-pa-uon'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('check-in')
WHERE d.slug = 'cau-pa-uon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/36/C%E1%BA%A7u_P%C3%A1_U%C3%B4n%2C_S%C6%A1n_La_Province.jpg',
       'Cầu Pá Uôn, Sơn La Province.jpg. Tác giả: chieutimviet. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cau-pa-uon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/36/C%E1%BA%A7u_P%C3%A1_U%C3%B4n%2C_S%C6%A1n_La_Province.jpg'
  );

-- Cao nguyên Mộc Châu | Tọa độ: Wikidata Q10744312
-- Ảnh: https://commons.wikimedia.org/wiki/File:Chemocchau.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cao nguyên Mộc Châu',
       'cao-nguyen-moc-chau',
       'Tỉnh Sơn La',
       'Cao nguyên Mộc Châu là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Tỉnh Sơn La. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.9219444,
       104.7522222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'SLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cao-nguyen-moc-chau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'cao-nguyen-moc-chau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/2f/Chemocchau.jpg',
       'Chemocchau.jpg. Tác giả: ePi.Longo. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cao-nguyen-moc-chau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/2f/Chemocchau.jpg'
  );

-- ===== THA | Tỉnh Thanh Hóa | 10 địa điểm =====

-- Thành nhà Hồ | Tọa độ: Wikidata Q190060
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ho_dynasty%27s_citadel,_Vietnam.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thành nhà Hồ',
       'thanh-nha-ho',
       'Xã Tây Đô, Tỉnh Thanh Hóa',
       'Thành nhà Hồ là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Tây Đô, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.0780556,
       105.6047222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thanh-nha-ho'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thanh-nha-ho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/06/Ho_dynasty%27s_citadel%2C_Vietnam.jpg',
       'Ho dynasty''s citadel, Vietnam.jpg. Tác giả: Loi Nguyen Duc. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thanh-nha-ho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/06/Ho_dynasty%27s_citadel%2C_Vietnam.jpg'
  );

-- Khu di tích Lam Kinh | Tọa độ: Wikidata Q10784247
-- Ảnh: https://commons.wikimedia.org/wiki/File:Lam_Kinh.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu di tích Lam Kinh',
       'khu-di-tich-lam-kinh',
       'Xã Lam Sơn, Tỉnh Thanh Hóa',
       'Khu di tích Lam Kinh là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Lam Sơn, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       19.9298512,
       105.4070938,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-di-tich-lam-kinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-di-tich-lam-kinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/57/Lam_Kinh.jpg',
       'Lam Kinh.jpg. Tác giả: Bùi Lê Việt Cường. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-di-tich-lam-kinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/57/Lam_Kinh.jpg'
  );

-- Vườn quốc gia Bến En | Tọa độ: Wikidata Q770339
-- Ảnh: https://commons.wikimedia.org/wiki/File:Lake_Song_Muc.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Bến En',
       'vuon-quoc-gia-ben-en',
       'Xã Xuân Thái, Tỉnh Thanh Hóa',
       'Vườn quốc gia Bến En là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Xuân Thái, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       19.6166667,
       105.5250000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-ben-en'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-ben-en'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/fc/Lake_Song_Muc.jpg',
       'Lake Song Muc.jpg. Tác giả: Hannes Zimmer. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-ben-en'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fc/Lake_Song_Muc.jpg'
  );

-- Bãi biển Sầm Sơn | Tọa độ: Wikidata Q1322460
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%C3%A3i_bi%E1%BB%83n_S%E1%BA%A7m_S%C6%A1n.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bãi biển Sầm Sơn',
       'bai-bien-sam-son',
       'Phường Sầm Sơn, Tỉnh Thanh Hóa',
       'Bãi biển Sầm Sơn là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Phường Sầm Sơn, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       19.7345370,
       105.9019370,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bai-bien-sam-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'bai-bien-sam-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/da/B%C3%A3i_bi%E1%BB%83n_S%E1%BA%A7m_S%C6%A1n.JPG',
       'Bãi biển Sầm Sơn.JPG. Tác giả: Nguyễn Thanh Quang. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bai-bien-sam-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/da/B%C3%A3i_bi%E1%BB%83n_S%E1%BA%A7m_S%C6%A1n.JPG'
  );

-- Cầu Hàm Rồng | Tọa độ: Wikidata Q4346741
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ham_Rong_Bridge.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cầu Hàm Rồng',
       'cau-ham-rong',
       'Phường Hàm Rồng, Tỉnh Thanh Hóa',
       'Cầu Hàm Rồng là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Hàm Rồng, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       19.8381000,
       105.7940000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cau-ham-rong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'cau-ham-rong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6a/Ham_Rong_Bridge.jpg',
       'Ham Rong Bridge.jpg. Tác giả: Rolers.FTU. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cau-ham-rong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6a/Ham_Rong_Bridge.jpg'
  );

-- Đền Bà Triệu | Tọa độ: Wikidata Q2791723
-- Ảnh: https://commons.wikimedia.org/wiki/File:Den-tho-ba-trieu.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền Bà Triệu',
       'den-ba-trieu',
       'Xã Triệu Lộc, Tỉnh Thanh Hóa',
       'Đền Bà Triệu là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Triệu Lộc, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       19.9293000,
       105.8195000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-ba-trieu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-ba-trieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/ff/Den-tho-ba-trieu.jpg',
       'Den-tho-ba-trieu.jpg. Tác giả: Mai Trung Dung. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-ba-trieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/ff/Den-tho-ba-trieu.jpg'
  );

-- Đền thờ Lê Hoàn | Tọa độ: Wikidata Q10841724
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%81n_L%C3%AA_Ho%C3%A0n.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đền thờ Lê Hoàn',
       'den-tho-le-hoan',
       'Xã Xuân Lập, Tỉnh Thanh Hóa',
       'Đền thờ Lê Hoàn là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Xuân Lập, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       19.9738520,
       105.5340170,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'den-tho-le-hoan'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'den-tho-le-hoan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b0/%C4%90%E1%BB%81n_L%C3%AA_Ho%C3%A0n.jpg',
       'Đền Lê Hoàn.jpg. Tác giả: AxitTDTbenzoic. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'den-tho-le-hoan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b0/%C4%90%E1%BB%81n_L%C3%AA_Ho%C3%A0n.jpg'
  );

-- Bia Vĩnh Lăng | Tọa độ: Wikidata Q10739843
-- Ảnh: https://commons.wikimedia.org/wiki/File:Bia_vinh_lang.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bia Vĩnh Lăng',
       'bia-vinh-lang',
       'Xã Lam Sơn, Tỉnh Thanh Hóa',
       'Bia Vĩnh Lăng là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Lam Sơn, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       19.9298512,
       105.4070938,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bia-vinh-lang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bia-vinh-lang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c4/Bia_vinh_lang.JPG',
       'Bia vinh lang.JPG. Tác giả: Đặng Thái Hoàng. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bia-vinh-lang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c4/Bia_vinh_lang.JPG'
  );

-- Nhà thờ chính tòa Thanh Hóa | Tọa độ: Wikidata Q16480554
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_Thanh_H%C3%B3a.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Thanh Hóa',
       'nha-tho-chinh-toa-thanh-hoa',
       'Phường Hạc Thành, Tỉnh Thanh Hóa',
       'Nhà thờ chính tòa Thanh Hóa là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hạc Thành, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       19.8138100,
       105.7785600,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-thanh-hoa'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-thanh-hoa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b6/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_Thanh_H%C3%B3a.jpg',
       'Nhà thờ Chính tòa Giáo phận Thanh Hóa.jpg. Tác giả: Maynardnguyen. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-thanh-hoa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b6/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_Thanh_H%C3%B3a.jpg'
  );

-- Khu bảo tồn thiên nhiên Pù Luông | Tọa độ: OpenStreetMap node/5191527721
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ru%E1%BB%99ng_b%E1%BA%ADc_thang_P%C3%B9_Lu%C3%B4ng_1_-_NKS.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu bảo tồn thiên nhiên Pù Luông',
       'khu-bao-ton-thien-nhien-pu-luong',
       'Xã Pù Luông, Tỉnh Thanh Hóa',
       'Khu bảo tồn thiên nhiên Pù Luông là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Pù Luông, Tỉnh Thanh Hóa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       20.4665270,
       105.1726820,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'THA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-bao-ton-thien-nhien-pu-luong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'khu-bao-ton-thien-nhien-pu-luong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/ad/Ru%E1%BB%99ng_b%E1%BA%ADc_thang_P%C3%B9_Lu%C3%B4ng_1_-_NKS.jpg',
       'Ruộng bậc thang Pù Luông 1 - NKS.jpg. Tác giả: NKSTTSSHNVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-bao-ton-thien-nhien-pu-luong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/ad/Ru%E1%BB%99ng_b%E1%BA%ADc_thang_P%C3%B9_Lu%C3%B4ng_1_-_NKS.jpg'
  );

-- ===== NAN | Tỉnh Nghệ An | 7 địa điểm =====

-- Khu di tích Kim Liên (Làng Sen) | Tọa độ: Wikidata Q6409093
-- Ảnh: https://commons.wikimedia.org/wiki/File:Kim_Lien_Monuments_Park.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu di tích Kim Liên (Làng Sen)',
       'khu-di-tich-kim-lien-lang-sen',
       'Xã Kim Liên, Tỉnh Nghệ An',
       'Khu di tích Kim Liên (Làng Sen) là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Kim Liên, Tỉnh Nghệ An. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.6740180,
       105.5544330,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NAN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-di-tich-kim-lien-lang-sen'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-di-tich-kim-lien-lang-sen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/82/Kim_Lien_Monuments_Park.JPG',
       'Kim Lien Monuments Park.JPG. Tác giả: Liftold at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-di-tich-kim-lien-lang-sen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/82/Kim_Lien_Monuments_Park.JPG'
  );

-- Thành cổ Vinh | Tọa độ: Wikidata Q109430586
-- Ảnh: https://commons.wikimedia.org/wiki/File:La_citadelle_de_Vinh.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thành cổ Vinh',
       'thanh-co-vinh',
       'Phường Thành Vinh, Tỉnh Nghệ An',
       'Thành cổ Vinh là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Thành Vinh, Tỉnh Nghệ An. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.6703420,
       105.6694320,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NAN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thanh-co-vinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thanh-co-vinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/24/La_citadelle_de_Vinh.jpg',
       'La citadelle de Vinh.jpg. Tác giả: Aéronautique militaire d''Indochine. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'thanh-co-vinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/24/La_citadelle_de_Vinh.jpg'
  );

-- Vườn quốc gia Pù Mát | Tọa độ: Wikidata Q2610809
-- Ảnh: https://commons.wikimedia.org/wiki/File:Annamite_range_pu_mat_2007_05.jpg | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Pù Mát',
       'vuon-quoc-gia-pu-mat',
       'Xã Châu Khê, Tỉnh Nghệ An',
       'Vườn quốc gia Pù Mát là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Châu Khê, Tỉnh Nghệ An. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.9833333,
       104.6666667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NAN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-pu-mat'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-pu-mat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/fb/Annamite_range_pu_mat_2007_05.jpg',
       'Annamite range pu mat 2007 05.jpg. Tác giả: Rolf Müller ( User:Rolfmueller ). Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-pu-mat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fb/Annamite_range_pu_mat_2007_05.jpg'
  );

-- Bảo tàng Xô viết Nghệ Tĩnh | Tọa độ: Wikidata Q10743290
-- Ảnh: https://commons.wikimedia.org/wiki/File:Museum_of_Xo_Viet_Nghe_Tinh.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Xô viết Nghệ Tĩnh',
       'bao-tang-xo-viet-nghe-tinh',
       'Phường Trường Vinh, Tỉnh Nghệ An',
       'Bảo tàng Xô viết Nghệ Tĩnh là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Trường Vinh, Tỉnh Nghệ An. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.6706944,
       105.6911944,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NAN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-xo-viet-nghe-tinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-xo-viet-nghe-tinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/91/Museum_of_Xo_Viet_Nghe_Tinh.jpg',
       'Museum of Xo Viet Nghe Tinh.jpg. Tác giả: Phó Nháy ( talk ) 16:21, 9 June 2011 (UTC). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-xo-viet-nghe-tinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/91/Museum_of_Xo_Viet_Nghe_Tinh.jpg'
  );

-- Nhà thờ chính tòa Xã Đoài | Tọa độ: Wikidata Q18460005
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_X%C3%A3_%C4%90o%C3%A0i_-_Gi%C3%A1o_ph%E1%BA%ADn_Vinh.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Xã Đoài',
       'nha-tho-chinh-toa-xa-doai',
       'Xã Nghi Lộc, Tỉnh Nghệ An',
       'Nhà thờ chính tòa Xã Đoài là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Nghi Lộc, Tỉnh Nghệ An. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.7855900,
       105.6149000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NAN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-xa-doai'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-xa-doai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9f/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_X%C3%A3_%C4%90o%C3%A0i_-_Gi%C3%A1o_ph%E1%BA%ADn_Vinh.jpg',
       'Nhà thờ Chính tòa Xã Đoài - Giáo phận Vinh.jpg. Tác giả: Maynardnguyen. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-xa-doai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9f/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_X%C3%A3_%C4%90o%C3%A0i_-_Gi%C3%A1o_ph%E1%BA%ADn_Vinh.jpg'
  );

-- Hồ Cầu Cau | Tọa độ: Wikidata Q109430328
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%93i_ch%C3%A8_Thanh_Ch%C6%B0%C6%A1ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Cầu Cau',
       'ho-cau-cau',
       'Xã Hoa Quân, Tỉnh Nghệ An',
       'Hồ Cầu Cau là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Hoa Quân, Tỉnh Nghệ An. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.7313889,
       105.2794444,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NAN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-cau-cau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-cau-cau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f1/%C4%90%E1%BB%93i_ch%C3%A8_Thanh_Ch%C6%B0%C6%A1ng.jpg',
       'Đồi chè Thanh Chương.jpg. Tác giả: NKSTTSSHNVN. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-cau-cau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f1/%C4%90%E1%BB%93i_ch%C3%A8_Thanh_Ch%C6%B0%C6%A1ng.jpg'
  );

-- Thác Khe Kèm | Tọa độ: OpenStreetMap node/4946873923
-- Ảnh: https://commons.wikimedia.org/wiki/File:Khe_Kem_Waterfall1,Con_Cuong,Nghe_An,Vietnam.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Khe Kèm',
       'thac-khe-kem',
       'Xã Môn Sơn, Tỉnh Nghệ An',
       'Thác Khe Kèm là địa điểm tham quan cảnh quan tự nhiên tại Xã Môn Sơn, Tỉnh Nghệ An. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.9700521,
       104.8001927,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'NAN'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-khe-kem'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-khe-kem'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6d/Khe_Kem_Waterfall1%2CCon_Cuong%2CNghe_An%2CVietnam.jpg',
       'Khe Kem Waterfall1,Con Cuong,Nghe An,Vietnam.jpg. Tác giả: KoheiU. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-khe-kem'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Khe_Kem_Waterfall1%2CCon_Cuong%2CNghe_An%2CVietnam.jpg'
  );

-- ===== HTH | Tỉnh Hà Tĩnh | 8 địa điểm =====

-- Dãy núi Hồng Lĩnh | Tọa độ: Wikidata Q893089
-- Ảnh: https://commons.wikimedia.org/wiki/File:N%C3%BAi_H%E1%BB%93ng_L%C4%A9nh,_nh%C3%ACn_t%E1%BB%AB_x%C3%A3_V%C6%B0%E1%BB%A3ng_L%E1%BB%99c,_huy%E1%BB%87n_Can_L%E1%BB%99c,_t%E1%BB%89nh_H%C3%A0_T%C4%A9nh.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Dãy núi Hồng Lĩnh',
       'day-nui-hong-linh',
       'Tỉnh Hà Tĩnh',
       'Dãy núi Hồng Lĩnh là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Tỉnh Hà Tĩnh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.5580556,
       105.7888889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HTH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'day-nui-hong-linh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'day-nui-hong-linh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/db/N%C3%BAi_H%E1%BB%93ng_L%C4%A9nh%2C_nh%C3%ACn_t%E1%BB%AB_x%C3%A3_V%C6%B0%E1%BB%A3ng_L%E1%BB%99c%2C_huy%E1%BB%87n_Can_L%E1%BB%99c%2C_t%E1%BB%89nh_H%C3%A0_T%C4%A9nh.jpg',
       'Núi Hồng Lĩnh, nhìn từ xã Vượng Lộc, huyện Can Lộc, tỉnh Hà Tĩnh.jpg. Tác giả: Anh Họ Nguyễn. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'day-nui-hong-linh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/db/N%C3%BAi_H%E1%BB%93ng_L%C4%A9nh%2C_nh%C3%ACn_t%E1%BB%AB_x%C3%A3_V%C6%B0%E1%BB%A3ng_L%E1%BB%99c%2C_huy%E1%BB%87n_Can_L%E1%BB%99c%2C_t%E1%BB%89nh_H%C3%A0_T%C4%A9nh.jpg'
  );

-- Nhà thờ chính tòa Văn Hạnh | Tọa độ: Wikidata Q61133365
-- Ảnh: https://commons.wikimedia.org/wiki/File:VanHanh.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Văn Hạnh',
       'nha-tho-chinh-toa-van-hanh',
       'Phường Trần Phú, Tỉnh Hà Tĩnh',
       'Nhà thờ chính tòa Văn Hạnh là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Trần Phú, Tỉnh Hà Tĩnh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.3749085,
       105.8777222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HTH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-van-hanh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-van-hanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/8a/VanHanh.jpg',
       'VanHanh.jpg. Tác giả: AnthonyLTT-HT. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-van-hanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8a/VanHanh.jpg'
  );

-- Ngã ba Đồng Lộc | Tọa độ: OpenStreetMap node/12245503530
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nga_Ba_Dong_Loc.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Ngã ba Đồng Lộc',
       'nga-ba-dong-loc',
       'Xã Đồng Lộc, Tỉnh Hà Tĩnh',
       'Ngã ba Đồng Lộc là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Đồng Lộc, Tỉnh Hà Tĩnh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.4022035,
       105.7395203,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HTH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nga-ba-dong-loc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nga-ba-dong-loc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/84/Nga_Ba_Dong_Loc.jpg',
       'Nga Ba Dong Loc.jpg. Tác giả: Khoitran1957. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nga-ba-dong-loc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/84/Nga_Ba_Dong_Loc.jpg'
  );

-- Chùa Hương Tích | Tọa độ: https://wiki.tamhoc.org/bach-khoa/place/chua-huong-tich-xa-thien-loc-huyen-can-loc-tinh-ha-tinh
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_H%C6%B0%C6%A1ng_T%C3%ADch,_H%C3%A0_T%C4%A9nh.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Hương Tích',
       'chua-huong-tich',
       'Xã Can Lộc, Tỉnh Hà Tĩnh',
       'Chùa Hương Tích là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Can Lộc, Tỉnh Hà Tĩnh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.5283333,
       105.7850000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HTH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-huong-tich'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-huong-tich'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f9/Ch%C3%B9a_H%C6%B0%C6%A1ng_T%C3%ADch%2C_H%C3%A0_T%C4%A9nh.JPG',
       'Chùa Hương Tích, Hà Tĩnh.JPG. Tác giả: Dongson.vmvn ( thảo luận ). Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-huong-tich'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f9/Ch%C3%B9a_H%C6%B0%C6%A1ng_T%C3%ADch%2C_H%C3%A0_T%C4%A9nh.JPG'
  );

-- Bãi biển Thiên Cầm | Tọa độ: OpenStreetMap way/1456837244
-- Ảnh: https://commons.wikimedia.org/wiki/File:Thiencambeach.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bãi biển Thiên Cầm',
       'bai-bien-thien-cam',
       'Xã Thiên Cầm, Tỉnh Hà Tĩnh',
       'Bãi biển Thiên Cầm là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Xã Thiên Cầm, Tỉnh Hà Tĩnh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.2771383,
       106.0980720,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HTH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bai-bien-thien-cam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'bai-bien-thien-cam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3d/Thiencambeach.jpg',
       'Thiencambeach.jpg. Tác giả: Khoitran1957. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bai-bien-thien-cam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3d/Thiencambeach.jpg'
  );

-- Khu lưu niệm Nguyễn Du | Tọa độ: OpenStreetMap node/7261144420
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_c%E1%BB%A5_Nguy%E1%BB%85n_Du.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu lưu niệm Nguyễn Du',
       'khu-luu-niem-nguyen-du',
       'Xã Tiên Điền, Tỉnh Hà Tĩnh',
       'Khu lưu niệm Nguyễn Du là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Xã Tiên Điền, Tỉnh Hà Tĩnh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.6647657,
       105.7667208,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HTH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-luu-niem-nguyen-du'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-luu-niem-nguyen-du'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b3/Nh%C3%A0_th%E1%BB%9D_c%E1%BB%A5_Nguy%E1%BB%85n_Du.jpg',
       'Nhà thờ cụ Nguyễn Du.jpg. Tác giả: Lê Thước (author of the book) Phan Sĩ Bàng (author of the book). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-luu-niem-nguyen-du'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b3/Nh%C3%A0_th%E1%BB%9D_c%E1%BB%A5_Nguy%E1%BB%85n_Du.jpg'
  );

-- Vườn quốc gia Vũ Quang | Tọa độ: Wikidata Q11697940
-- Ảnh: https://commons.wikimedia.org/wiki/File:V%C6%B0%E1%BB%9Dn_qu%E1%BB%91c_gia_V%C5%A9_Quang.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Vũ Quang',
       'vuon-quoc-gia-vu-quang',
       'Xã Vũ Quang, Tỉnh Hà Tĩnh',
       'Vườn quốc gia Vũ Quang là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Vũ Quang, Tỉnh Hà Tĩnh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       18.2917000,
       105.4080000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HTH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-vu-quang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-vu-quang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/19/V%C6%B0%E1%BB%9Dn_qu%E1%BB%91c_gia_V%C5%A9_Quang.jpg',
       'Vườn quốc gia Vũ Quang.jpg. Tác giả: BFDI21O. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-vu-quang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/19/V%C6%B0%E1%BB%9Dn_qu%E1%BB%91c_gia_V%C5%A9_Quang.jpg'
  );

-- Đèo Ngang | Tọa độ: Wikidata Q1924257; đèo trên ranh giới Hà Tĩnh và Quảng Trị; địa điểm thuộc vùng giáp ranh, không khẳng định ranh giới chính xác của điểm GPS
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%C3%A8oNgang-2073234670_e426170883_o.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đèo Ngang',
       'deo-ngang',
       'Tỉnh Hà Tĩnh',
       'Đèo Ngang là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Tỉnh Hà Tĩnh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.9561111,
       106.4677778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HTH'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'deo-ngang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'deo-ngang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/81/%C4%90%C3%A8oNgang-2073234670_e426170883_o.jpg',
       'ĐèoNgang-2073234670 e426170883 o.jpg. Tác giả: onlynick. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'deo-ngang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/81/%C4%90%C3%A8oNgang-2073234670_e426170883_o.jpg'
  );

-- ===== QTI | Tỉnh Quảng Trị | 11 địa điểm =====

-- Vườn quốc gia Phong Nha – Kẻ Bàng | Tọa độ: Wikidata Q23513
-- Ảnh: https://commons.wikimedia.org/wiki/File:Phongnhatourism.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Phong Nha – Kẻ Bàng',
       'vuon-quoc-gia-phong-nha-ke-bang',
       'Xã Thượng Trạch, Tỉnh Quảng Trị',
       'Vườn quốc gia Phong Nha – Kẻ Bàng là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Thượng Trạch, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.5333333,
       106.1500000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-phong-nha-ke-bang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-phong-nha-ke-bang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/08/Phongnhatourism.jpg',
       'Phongnhatourism.jpg. Tác giả: Genghiskhanviet. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-phong-nha-ke-bang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/08/Phongnhatourism.jpg'
  );

-- Động Phong Nha | Tọa độ: Wikidata Q3395915
-- Ảnh: https://commons.wikimedia.org/wiki/File:Phongnhakebang2.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Động Phong Nha',
       'dong-phong-nha',
       'Xã Phong Nha, Tỉnh Quảng Trị',
       'Động Phong Nha là địa điểm tham quan cảnh quan tự nhiên tại Xã Phong Nha, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.5823815,
       106.2824154,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dong-phong-nha'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dong-phong-nha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c9/Phongnhakebang2.jpg',
       'Phongnhakebang2.jpg. Tác giả: Genghiskhanviet. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'dong-phong-nha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c9/Phongnhakebang2.jpg'
  );

-- Động Thiên Đường | Tọa độ: Wikidata Q43171
-- Ảnh: https://commons.wikimedia.org/wiki/File:ThienDuongCave1.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Động Thiên Đường',
       'dong-thien-duong',
       'Xã Phong Nha, Tỉnh Quảng Trị',
       'Động Thiên Đường là địa điểm tham quan cảnh quan tự nhiên tại Xã Phong Nha, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.5195141,
       106.2229718,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dong-thien-duong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dong-thien-duong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9f/ThienDuongCave1.jpg',
       'ThienDuongCave1.jpg. Tác giả: Genghiskhan. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dong-thien-duong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9f/ThienDuongCave1.jpg'
  );

-- Hang Sơn Đoòng | Tọa độ: Wikidata Q44889
-- Ảnh: https://commons.wikimedia.org/wiki/File:Son_Doong_Cave_5.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hang Sơn Đoòng',
       'hang-son-doong',
       'Xã Thượng Trạch, Tỉnh Quảng Trị',
       'Hang Sơn Đoòng là địa điểm tham quan cảnh quan tự nhiên tại Xã Thượng Trạch, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.4569444,
       106.2875000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hang-son-doong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'hang-son-doong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/51/Son_Doong_Cave_5.jpg',
       'Son Doong Cave 5.jpg. Tác giả: Doug Knuth from Woodstock, IL. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hang-son-doong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/51/Son_Doong_Cave_5.jpg'
  );

-- Thành cổ Quảng Trị | Tọa độ: Wikidata Q10825609
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A0nh_c%E1%BB%95_Qu%E1%BA%A3ng_Tr%E1%BB%8B_4.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thành cổ Quảng Trị',
       'thanh-co-quang-tri',
       'Phường Quảng Trị, Tỉnh Quảng Trị',
       'Thành cổ Quảng Trị là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Quảng Trị, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.7539200,
       107.1895100,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thanh-co-quang-tri'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thanh-co-quang-tri'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/09/Th%C3%A0nh_c%E1%BB%95_Qu%E1%BA%A3ng_Tr%E1%BB%8B_4.jpg',
       'Thành cổ Quảng Trị 4.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thanh-co-quang-tri'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/09/Th%C3%A0nh_c%E1%BB%95_Qu%E1%BA%A3ng_Tr%E1%BB%8B_4.jpg'
  );

-- Địa đạo Vịnh Mốc | Tọa độ: Wikidata Q738218
-- Ảnh: https://commons.wikimedia.org/wiki/File:Going_down_to_the_next_level.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Địa đạo Vịnh Mốc',
       'dia-dao-vinh-moc',
       'Xã Cửa Tùng, Tỉnh Quảng Trị',
       'Địa đạo Vịnh Mốc là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Cửa Tùng, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.0730000,
       107.1110000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dia-dao-vinh-moc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dia-dao-vinh-moc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/ff/Going_down_to_the_next_level.JPG',
       'Going down to the next level.JPG. Tác giả: Pen war. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dia-dao-vinh-moc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/ff/Going_down_to_the_next_level.JPG'
  );

-- Cầu Hiền Lương | Tọa độ: Wikidata Q1537236
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tour_of_the_DMZ,_Vietnam_(17100711821).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cầu Hiền Lương',
       'cau-hien-luong',
       'Xã Cửa Tùng, Tỉnh Quảng Trị',
       'Cầu Hiền Lương là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Xã Cửa Tùng, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.0043700,
       107.0517460,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cau-hien-luong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'cau-hien-luong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/19/Tour_of_the_DMZ%2C_Vietnam_%2817100711821%29.jpg',
       'Tour of the DMZ, Vietnam (17100711821).jpg. Tác giả: Ryan Milani. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cau-hien-luong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/19/Tour_of_the_DMZ%2C_Vietnam_%2817100711821%29.jpg'
  );

-- Nghĩa trang liệt sĩ Trường Sơn | Tọa độ: Wikidata Q7849235
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ngh%C4%A9a_trang_li%E1%BB%87t_s%C4%A9_Tr%C6%B0%E1%BB%9Dng_S%C6%A1n.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nghĩa trang liệt sĩ Trường Sơn',
       'nghia-trang-liet-si-truong-son',
       'Xã Cồn Tiên, Tỉnh Quảng Trị',
       'Nghĩa trang liệt sĩ Trường Sơn là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Cồn Tiên, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.9586210,
       106.9548588,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nghia-trang-liet-si-truong-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nghia-trang-liet-si-truong-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/95/Ngh%C4%A9a_trang_li%E1%BB%87t_s%C4%A9_Tr%C6%B0%E1%BB%9Dng_S%C6%A1n.JPG',
       'Nghĩa trang liệt sĩ Trường Sơn.JPG. Tác giả: Liftold ( thảo luận ). Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nghia-trang-liet-si-truong-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/95/Ngh%C4%A9a_trang_li%E1%BB%87t_s%C4%A9_Tr%C6%B0%E1%BB%9Dng_S%C6%A1n.JPG'
  );

-- Nhà thờ Tam Tòa | Tọa độ: Wikidata Q7680488
-- Ảnh: https://commons.wikimedia.org/wiki/File:TamToa.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Tam Tòa',
       'nha-tho-tam-toa',
       'Phường Đồng Hới, Tỉnh Quảng Trị',
       'Nhà thờ Tam Tòa là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Đồng Hới, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.4749739,
       106.6233565,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-tam-toa'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-tam-toa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/09/TamToa.jpg',
       'TamToa.jpg. Tác giả: Toanvungtau. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-tam-toa'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/09/TamToa.jpg'
  );

-- Chùa Hoằng Phúc | Tọa độ: Wikidata Q20025373
-- Ảnh: https://commons.wikimedia.org/wiki/File:HoangPhucPagoda5.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Hoằng Phúc',
       'chua-hoang-phuc',
       'Xã Trường Phú, Tỉnh Quảng Trị',
       'Chùa Hoằng Phúc là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Trường Phú, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.1800000,
       106.7350000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-hoang-phuc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-hoang-phuc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/11/HoangPhucPagoda5.jpg',
       'HoangPhucPagoda5.jpg. Tác giả: Genghiskhan. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-hoang-phuc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/11/HoangPhucPagoda5.jpg'
  );

-- Hang Én | Tọa độ: Wikidata Q22278419
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hang_%C3%89n_Cave_-_201505_-_JB.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hang Én',
       'hang-en',
       'Xã Thượng Trạch, Tỉnh Quảng Trị',
       'Hang Én là địa điểm tham quan cảnh quan tự nhiên tại Xã Thượng Trạch, Tỉnh Quảng Trị. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       17.4345655,
       106.3003618,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QTI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hang-en'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'hang-en'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/43/Hang_%C3%89n_Cave_-_201505_-_JB.jpg',
       'Hang Én Cave - 201505 - JB.jpg. Tác giả: Jérémie B.. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hang-en'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/43/Hang_%C3%89n_Cave_-_201505_-_JB.jpg'
  );

-- ===== HUE | Thành phố Huế | 12 địa điểm =====

-- Hoàng thành Huế | Tọa độ: Wikidata Q10769129
-- Ảnh: https://commons.wikimedia.org/wiki/File:Citadel_Hue.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hoàng thành Huế',
       'hoang-thanh-hue',
       'Phường Phú Xuân, Thành phố Huế',
       'Hoàng thành Huế là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Phú Xuân, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.4694444,
       107.5777778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hoang-thanh-hue'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'hoang-thanh-hue'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9f/Citadel_Hue.jpg',
       'Citadel Hue.jpg. Tác giả: https://www.flickr.com/photos/sixty4coupe/. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hoang-thanh-hue'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9f/Citadel_Hue.jpg'
  );

-- Chùa Thiên Mụ | Tọa độ: Wikidata Q975568
-- Ảnh: https://commons.wikimedia.org/wiki/File:Exit_gate_of_Thi%C3%AAn_M%E1%BB%A5_Pagoda.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Thiên Mụ',
       'chua-thien-mu',
       'Phường Kim Long, Thành phố Huế',
       'Chùa Thiên Mụ là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Kim Long, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.4535990,
       107.5448120,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-thien-mu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-thien-mu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6b/Exit_gate_of_Thi%C3%AAn_M%E1%BB%A5_Pagoda.jpg',
       'Exit gate of Thiên Mụ Pagoda.jpg. Tác giả: SerChevalerie. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-thien-mu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6b/Exit_gate_of_Thi%C3%AAn_M%E1%BB%A5_Pagoda.jpg'
  );

-- Lăng Khải Định | Tọa độ: Wikidata Q7818621
-- Ảnh: https://commons.wikimedia.org/wiki/File:Emperor_Khai_Dinh_in_Hue_(39543600561).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Lăng Khải Định',
       'lang-khai-dinh',
       'Phường Thủy Xuân, Thành phố Huế',
       'Lăng Khải Định là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Thủy Xuân, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.3986000,
       107.5880000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'lang-khai-dinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'lang-khai-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c6/Emperor_Khai_Dinh_in_Hue_%2839543600561%29.jpg',
       'Emperor Khai Dinh in Hue (39543600561).jpg. Tác giả: dronepicr. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'lang-khai-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c6/Emperor_Khai_Dinh_in_Hue_%2839543600561%29.jpg'
  );

-- Lăng Minh Mạng | Tọa độ: Wikidata Q7481070
-- Ảnh: https://commons.wikimedia.org/wiki/File:L%C4%83ng_Minh_M%E1%BA%A1ng_-_Mausoleum_of_Emperor_Minh_M%E1%BA%A1ng_(2024)_-_img_05.jpg | Giấy phép: https://creativecommons.org/licenses/by/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Lăng Minh Mạng',
       'lang-minh-mang',
       'Phường Kim Long, Thành phố Huế',
       'Lăng Minh Mạng là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Kim Long, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.3877778,
       107.5677778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'lang-minh-mang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'lang-minh-mang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/48/L%C4%83ng_Minh_M%E1%BA%A1ng_-_Mausoleum_of_Emperor_Minh_M%E1%BA%A1ng_%282024%29_-_img_05.jpg',
       'Lăng Minh Mạng - Mausoleum of Emperor Minh Mạng (2024) - img 05.jpg. Tác giả: Chainwit.. Giấy phép: CC BY 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'lang-minh-mang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/48/L%C4%83ng_Minh_M%E1%BA%A1ng_-_Mausoleum_of_Emperor_Minh_M%E1%BA%A1ng_%282024%29_-_img_05.jpg'
  );

-- Lăng Tự Đức | Tọa độ: Wikidata Q7481171
-- Ảnh: https://commons.wikimedia.org/wiki/File:TuDucTombeau_06.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Lăng Tự Đức',
       'lang-tu-duc',
       'Phường Thủy Xuân, Thành phố Huế',
       'Lăng Tự Đức là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Thủy Xuân, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.4325000,
       107.5660000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'lang-tu-duc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'lang-tu-duc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/64/TuDucTombeau_06.jpg',
       'TuDucTombeau 06.jpg. Tác giả: BluesyPete. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'lang-tu-duc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/64/TuDucTombeau_06.jpg'
  );

-- Lăng Gia Long | Tọa độ: Wikidata Q7818615
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tombe_de_Gia_Long.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Lăng Gia Long',
       'lang-gia-long',
       'Phường Kim Long, Thành phố Huế',
       'Lăng Gia Long là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Kim Long, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.3750000,
       107.5960000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'lang-gia-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'lang-gia-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/bd/Tombe_de_Gia_Long.JPG',
       'Tombe de Gia Long.JPG. Tác giả: BluesyPete. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'lang-gia-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bd/Tombe_de_Gia_Long.JPG'
  );

-- Cầu Trường Tiền | Tọa độ: Wikidata Q10752407
-- Ảnh: https://commons.wikimedia.org/wiki/File:2024-07_C%E1%BA%A7u_Tr%C6%B0%E1%BB%9Dng_Ti%E1%BB%81n_-_Truong_Tien_Bridge_-_Hu%E1%BA%BF_-_img_09.jpg | Giấy phép: https://creativecommons.org/licenses/by/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cầu Trường Tiền',
       'cau-truong-tien',
       'Phường Thuận Hóa, Thành phố Huế',
       'Cầu Trường Tiền là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Thuận Hóa, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.4688890,
       107.5886110,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cau-truong-tien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('check-in')
WHERE d.slug = 'cau-truong-tien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9f/2024-07_C%E1%BA%A7u_Tr%C6%B0%E1%BB%9Dng_Ti%E1%BB%81n_-_Truong_Tien_Bridge_-_Hu%E1%BA%BF_-_img_09.jpg',
       '2024-07 Cầu Trường Tiền - Truong Tien Bridge - Huế - img 09.jpg. Tác giả: Chainwit.. Giấy phép: CC BY 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cau-truong-tien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9f/2024-07_C%E1%BA%A7u_Tr%C6%B0%E1%BB%9Dng_Ti%E1%BB%81n_-_Truong_Tien_Bridge_-_Hu%E1%BA%BF_-_img_09.jpg'
  );

-- Điện Hòn Chén | Tọa độ: Wikidata Q10840229
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90i%E1%BB%87n_H%C3%B2n_Ch%C3%A9n1.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Điện Hòn Chén',
       'dien-hon-chen',
       'Phường Kim Long, Thành phố Huế',
       'Điện Hòn Chén là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Kim Long, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.4219560,
       107.5629690,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dien-hon-chen'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dien-hon-chen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f7/%C4%90i%E1%BB%87n_H%C3%B2n_Ch%C3%A9n1.jpg',
       'Điện Hòn Chén1.jpg. Tác giả: Lưu Ly ( thảo luận ). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'dien-hon-chen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f7/%C4%90i%E1%BB%87n_H%C3%B2n_Ch%C3%A9n1.jpg'
  );

-- Vườn quốc gia Bạch Mã | Tọa độ: Wikidata Q649680
-- Ảnh: https://commons.wikimedia.org/wiki/File:Bach_Ma_NP2.jpg | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Bạch Mã',
       'vuon-quoc-gia-bach-ma',
       'Xã Phú Lộc, Thành phố Huế',
       'Vườn quốc gia Bạch Mã là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Phú Lộc, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.2000000,
       107.8666667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-bach-ma'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-bach-ma'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/67/Bach_Ma_NP2.jpg',
       'Bach Ma NP2.jpg. Tác giả: Duncan Wright. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-bach-ma'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/67/Bach_Ma_NP2.jpg'
  );

-- Phá Tam Giang | Tọa độ: Wikidata Q10805682
-- Ảnh: https://commons.wikimedia.org/wiki/File:Aerial_view_of_the_Tam_Giang_Lagoon.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Phá Tam Giang',
       'pha-tam-giang',
       'Xã Đan Điền, Thành phố Huế',
       'Phá Tam Giang là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Đan Điền, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.6319444,
       107.4719444,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'pha-tam-giang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'pha-tam-giang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/ab/Aerial_view_of_the_Tam_Giang_Lagoon.jpg',
       'Aerial view of the Tam Giang Lagoon.jpg. Tác giả: Christophe95. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'pha-tam-giang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/ab/Aerial_view_of_the_Tam_Giang_Lagoon.jpg'
  );

-- Vịnh Lăng Cô | Tọa độ: Wikidata Q6711613
-- Ảnh: https://commons.wikimedia.org/wiki/File:Langco_in_Vietnam.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vịnh Lăng Cô',
       'vinh-lang-co',
       'Xã Chân Mây - Lăng Cô, Thành phố Huế',
       'Vịnh Lăng Cô là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Xã Chân Mây - Lăng Cô, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.2136111,
       108.0588889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vinh-lang-co'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vinh-lang-co'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/93/Langco_in_Vietnam.jpg',
       'Langco in Vietnam.jpg. Tác giả: Genghiskhanviet. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vinh-lang-co'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/93/Langco_in_Vietnam.jpg'
  );

-- Cung An Định | Tọa độ: Wikidata Q10751137
-- Ảnh: https://commons.wikimedia.org/wiki/File:AnDinhResidence5.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cung An Định',
       'cung-an-dinh',
       'Phường Thuận Hóa, Thành phố Huế',
       'Cung An Định là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Thuận Hóa, Thành phố Huế. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.4564750,
       107.5984240,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HUE'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cung-an-dinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'cung-an-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0a/AnDinhResidence5.jpg',
       'AnDinhResidence5.jpg. Tác giả: Lưu Ly. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'cung-an-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0a/AnDinhResidence5.jpg'
  );

-- ===== DNG | Thành phố Đà Nẵng | 12 địa điểm =====

-- Phố cổ Hội An | Tọa độ: Wikidata Q5965459
-- Ảnh: https://commons.wikimedia.org/wiki/File:Boat_by_the_water_-_Hoi_An_(16922189291).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Phố cổ Hội An',
       'pho-co-hoi-an',
       'Phường Hội An, Thành phố Đà Nẵng',
       'Phố cổ Hội An là địa điểm tham quan văn hóa và đời sống địa phương tại Phường Hội An, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.8771350,
       108.3286310,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'pho-co-hoi-an'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'pho-co-hoi-an'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d5/Boat_by_the_water_-_Hoi_An_%2816922189291%29.jpg',
       'Boat by the water - Hoi An (16922189291).jpg. Tác giả: Ryan Milani. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'pho-co-hoi-an'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d5/Boat_by_the_water_-_Hoi_An_%2816922189291%29.jpg'
  );

-- Thánh địa Mỹ Sơn | Tọa độ: Wikidata Q391406
-- Ảnh: https://commons.wikimedia.org/wiki/File:M%E1%BB%B9_S%C6%A1n_Vietnam_Temple.jpg | Giấy phép: https://creativecommons.org/licenses/by/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thánh địa Mỹ Sơn',
       'thanh-dia-my-son',
       'Xã Thu Bồn, Thành phố Đà Nẵng',
       'Thánh địa Mỹ Sơn là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Xã Thu Bồn, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.7632400,
       108.1244460,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thanh-dia-my-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thanh-dia-my-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b5/M%E1%BB%B9_S%C6%A1n_Vietnam_Temple.jpg',
       'Mỹ Sơn Vietnam Temple.jpg. Tác giả: Andre Hospers. Giấy phép: CC BY 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thanh-dia-my-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b5/M%E1%BB%B9_S%C6%A1n_Vietnam_Temple.jpg'
  );

-- Ngũ Hành Sơn | Tọa độ: Wikidata Q6755207
-- Ảnh: https://commons.wikimedia.org/wiki/File:Marble_Mountains_View_3.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Ngũ Hành Sơn',
       'ngu-hanh-son',
       'Phường Ngũ Hành Sơn, Thành phố Đà Nẵng',
       'Ngũ Hành Sơn là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Phường Ngũ Hành Sơn, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.0000000,
       108.2600000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ngu-hanh-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ngu-hanh-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/70/Marble_Mountains_View_3.JPG',
       'Marble Mountains View 3.JPG. Tác giả: Dragfyre. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ngu-hanh-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/70/Marble_Mountains_View_3.JPG'
  );

-- Bán đảo Sơn Trà | Tọa độ: Wikidata Q7560606
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ban_dao_Son_Tra.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bán đảo Sơn Trà',
       'ban-dao-son-tra',
       'Phường Sơn Trà, Thành phố Đà Nẵng',
       'Bán đảo Sơn Trà là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Phường Sơn Trà, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.1238889,
       108.2786111,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ban-dao-son-tra'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ban-dao-son-tra'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/8d/Ban_dao_Son_Tra.jpg',
       'Ban dao Son Tra.jpg. Tác giả: Phó Nháy ( talk ). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'ban-dao-son-tra'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8d/Ban_dao_Son_Tra.jpg'
  );

-- Bãi biển Mỹ Khê | Tọa độ: Wikidata Q10796763
-- Ảnh: https://commons.wikimedia.org/wiki/File:My_Khe_Beach,_Da_Nang,_Vietnam.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bãi biển Mỹ Khê',
       'bai-bien-my-khe',
       'Phường An Hải, Thành phố Đà Nẵng',
       'Bãi biển Mỹ Khê là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Phường An Hải, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.0702778,
       108.2463889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bai-bien-my-khe'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'bai-bien-my-khe'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c0/My_Khe_Beach%2C_Da_Nang%2C_Vietnam.jpg',
       'My Khe Beach, Da Nang, Vietnam.jpg. Tác giả: . Ray in Manila. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bai-bien-my-khe'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c0/My_Khe_Beach%2C_Da_Nang%2C_Vietnam.jpg'
  );

-- Cầu Rồng (Đà Nẵng) | Tọa độ: Wikidata Q5305270
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BA%A7u_R%E1%BB%93ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cầu Rồng (Đà Nẵng)',
       'cau-rong-da-nang',
       'Phường Hải Châu, Thành phố Đà Nẵng',
       'Cầu Rồng (Đà Nẵng) là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Hải Châu, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.0611111,
       108.2266667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cau-rong-da-nang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('check-in')
WHERE d.slug = 'cau-rong-da-nang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/4a/C%E1%BA%A7u_R%E1%BB%93ng.jpg',
       'Cầu Rồng.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cau-rong-da-nang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/4a/C%E1%BA%A7u_R%E1%BB%93ng.jpg'
  );

-- Bảo tàng Điêu khắc Chăm Đà Nẵng | Tọa độ: Wikidata Q6940790
-- Ảnh: https://commons.wikimedia.org/wiki/File:Le_mus%C3%A9e_Cham_(Da_Nang)_(4395751687).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Điêu khắc Chăm Đà Nẵng',
       'bao-tang-dieu-khac-cham-da-nang',
       'Phường Hải Châu, Thành phố Đà Nẵng',
       'Bảo tàng Điêu khắc Chăm Đà Nẵng là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Hải Châu, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.0598940,
       108.2226410,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-dieu-khac-cham-da-nang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-dieu-khac-cham-da-nang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/be/Le_mus%C3%A9e_Cham_%28Da_Nang%29_%284395751687%29.jpg',
       'Le musée Cham (Da Nang) (4395751687).jpg. Tác giả: Jean-Pierre Dalbéra from Paris, France. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-dieu-khac-cham-da-nang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/be/Le_mus%C3%A9e_Cham_%28Da_Nang%29_%284395751687%29.jpg'
  );

-- Chùa Cầu | Tọa độ: Wikidata Q1091054
-- Ảnh: https://commons.wikimedia.org/wiki/File:2024_H%E1%BB%99i_An_-_Japanese_Covered_Bridge_(Ch%C3%B9a_C%E1%BA%A7u)_after_renovation_-_img_11.jpg | Giấy phép: https://creativecommons.org/licenses/by/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Cầu',
       'chua-cau',
       'Phường Hội An, Thành phố Đà Nẵng',
       'Chùa Cầu là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hội An, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.8771900,
       108.3259681,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-cau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-cau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b8/2024_H%E1%BB%99i_An_-_Japanese_Covered_Bridge_%28Ch%C3%B9a_C%E1%BA%A7u%29_after_renovation_-_img_11.jpg',
       '2024 Hội An - Japanese Covered Bridge (Chùa Cầu) after renovation - img 11.jpg. Tác giả: Chainwit.. Giấy phép: CC BY 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-cau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b8/2024_H%E1%BB%99i_An_-_Japanese_Covered_Bridge_%28Ch%C3%B9a_C%E1%BA%A7u%29_after_renovation_-_img_11.jpg'
  );

-- Cù lao Chàm | Tọa độ: Wikidata Q386184
-- Ảnh: https://commons.wikimedia.org/wiki/File:ChamIslands1.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cù lao Chàm',
       'cu-lao-cham',
       'Xã Tân Hiệp, Thành phố Đà Nẵng',
       'Cù lao Chàm là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Xã Tân Hiệp, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.9524200,
       108.5203700,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cu-lao-cham'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'cu-lao-cham'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b5/ChamIslands1.jpg',
       'ChamIslands1.jpg. Tác giả: DuyenPaul. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'cu-lao-cham'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b5/ChamIslands1.jpg'
  );

-- Khu du lịch Bà Nà | Tọa độ: Wikidata Q5004763
-- Ảnh: https://commons.wikimedia.org/wiki/File:Panoramic_View_2.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu du lịch Bà Nà',
       'khu-du-lich-ba-na',
       'Xã Hòa Vang, Thành phố Đà Nẵng',
       'Khu du lịch Bà Nà là địa điểm tham quan cảnh quan và thiên nhiên tại Xã Hòa Vang, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.9955556,
       107.9941667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-du-lich-ba-na'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('vui-choi', 'check-in')
WHERE d.slug = 'khu-du-lich-ba-na'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/21/Panoramic_View_2.jpg',
       'Panoramic View 2.jpg. Tác giả: Thevu69. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-du-lich-ba-na'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/21/Panoramic_View_2.jpg'
  );

-- Cầu Vàng | Tọa độ: Wikidata Q55954790
-- Ảnh: https://commons.wikimedia.org/wiki/File:The_Golden_Bridge,_Ba_Na_Hills,_Vietnam.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cầu Vàng',
       'cau-vang',
       'Xã Hòa Vang, Thành phố Đà Nẵng',
       'Cầu Vàng là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Xã Hòa Vang, Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.9948600,
       107.9962500,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cau-vang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('check-in')
WHERE d.slug = 'cau-vang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/a5/The_Golden_Bridge%2C_Ba_Na_Hills%2C_Vietnam.jpg',
       'The Golden Bridge, Ba Na Hills, Vietnam.jpg. Tác giả: . Ray in Manila. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cau-vang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a5/The_Golden_Bridge%2C_Ba_Na_Hills%2C_Vietnam.jpg'
  );

-- Đèo Hải Vân | Tọa độ: OpenStreetMap node/1036552571
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hai_Van_Pass.jpg | Giấy phép: https://creativecommons.org/licenses/by/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đèo Hải Vân',
       'deo-hai-van',
       'Thành phố Đà Nẵng',
       'Đèo Hải Vân là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Thành phố Đà Nẵng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       16.1874495,
       108.1307217,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'deo-hai-van'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'deo-hai-van'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/7f/Hai_Van_Pass.jpg',
       'Hai Van Pass.jpg. Tác giả: Andre Hospers. Giấy phép: CC BY 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'deo-hai-van'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7f/Hai_Van_Pass.jpg'
  );

-- ===== QNG | Tỉnh Quảng Ngãi | 8 địa điểm =====

-- Đảo Lý Sơn | Tọa độ: Wikidata Q1320095
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ly_Son3.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đảo Lý Sơn',
       'dao-ly-son',
       'Đặc khu Lý Sơn, Tỉnh Quảng Ngãi',
       'Đảo Lý Sơn là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Đặc khu Lý Sơn, Tỉnh Quảng Ngãi. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.3808333,
       109.1175000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dao-ly-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dao-ly-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ef/Ly_Son3.jpg',
       'Ly Son3.jpg. Tác giả: BertholdD. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dao-ly-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ef/Ly_Son3.jpg'
  );

-- Khu chứng tích Sơn Mỹ | Tọa độ: Wikidata Q6983802
-- Ảnh: https://commons.wikimedia.org/wiki/File:Monument_of_the_My_Lai_Massacre_(2).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu chứng tích Sơn Mỹ',
       'khu-chung-tich-son-my',
       'Xã Tịnh Khê, Tỉnh Quảng Ngãi',
       'Khu chứng tích Sơn Mỹ là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Tịnh Khê, Tỉnh Quảng Ngãi. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.1800000,
       108.8863889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-chung-tich-son-my'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-chung-tich-son-my'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/89/Monument_of_the_My_Lai_Massacre_%282%29.jpg',
       'Monument of the My Lai Massacre (2).jpg. Tác giả: -JvL- from Netherlands. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-chung-tich-son-my'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/89/Monument_of_the_My_Lai_Massacre_%282%29.jpg'
  );

-- Nhà thờ gỗ Kon Tum | Tọa độ: Wikidata Q10800901
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_g%E1%BB%97_Kon_Tum.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ gỗ Kon Tum',
       'nha-tho-go-kon-tum',
       'Phường Kon Tum, Tỉnh Quảng Ngãi',
       'Nhà thờ gỗ Kon Tum là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Kon Tum, Tỉnh Quảng Ngãi. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       14.3450370,
       108.0131580,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-go-kon-tum'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-go-kon-tum'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/dd/Nh%C3%A0_th%E1%BB%9D_g%E1%BB%97_Kon_Tum.jpg',
       'Nhà thờ gỗ Kon Tum.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-go-kon-tum'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/dd/Nh%C3%A0_th%E1%BB%9D_g%E1%BB%97_Kon_Tum.jpg'
  );

-- Khu du lịch Măng Đen | Tọa độ: Wikidata Q10796319
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%E1%BB%8B_tr%E1%BA%A5n_M%C4%83ng_%C4%90en.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu du lịch Măng Đen',
       'khu-du-lich-mang-den',
       'Xã Măng Đen, Tỉnh Quảng Ngãi',
       'Khu du lịch Măng Đen là địa điểm tham quan cảnh quan và thiên nhiên tại Xã Măng Đen, Tỉnh Quảng Ngãi. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       14.5997239,
       108.2920198,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-du-lich-mang-den'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'khu-du-lich-mang-den'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f4/Th%E1%BB%8B_tr%E1%BA%A5n_M%C4%83ng_%C4%90en.jpg',
       'Thị trấn Măng Đen.jpg. Tác giả: Trile Media. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-du-lich-mang-den'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f4/Th%E1%BB%8B_tr%E1%BA%A5n_M%C4%83ng_%C4%90en.jpg'
  );

-- Vườn quốc gia Chư Mom Ray | Tọa độ: Wikidata Q1934378
-- Ảnh: https://commons.wikimedia.org/wiki/File:Stream_in_Kon_Tum_3.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Chư Mom Ray',
       'vuon-quoc-gia-chu-mom-ray',
       'Xã Rờ Kơi, Tỉnh Quảng Ngãi',
       'Vườn quốc gia Chư Mom Ray là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Rờ Kơi, Tỉnh Quảng Ngãi. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       14.4666667,
       107.6333333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-chu-mom-ray'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-chu-mom-ray'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f7/Stream_in_Kon_Tum_3.jpg',
       'Stream in Kon Tum 3.jpg. Tác giả: Violetbonmua. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-chu-mom-ray'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f7/Stream_in_Kon_Tum_3.jpg'
  );

-- Hồ Thới Lới | Tọa độ: Wikidata Q78334560
-- Ảnh: https://commons.wikimedia.org/wiki/File:H%E1%BB%93_Th%E1%BB%9Bi_L%E1%BB%9Bi_(An_H%E1%BA%A3i-L%C3%BD_S%C6%A1n-Qu%E1%BA%A3ng_Ng%C3%A3i)_-_panoramio.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Thới Lới',
       'ho-thoi-loi',
       'Đặc khu Lý Sơn, Tỉnh Quảng Ngãi',
       'Hồ Thới Lới là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Đặc khu Lý Sơn, Tỉnh Quảng Ngãi. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.3835556,
       109.1303889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-thoi-loi'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-thoi-loi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b9/H%E1%BB%93_Th%E1%BB%9Bi_L%E1%BB%9Bi_%28An_H%E1%BA%A3i-L%C3%BD_S%C6%A1n-Qu%E1%BA%A3ng_Ng%C3%A3i%29_-_panoramio.jpg',
       'Hồ Thới Lới (An Hải-Lý Sơn-Quảng Ngãi) - panoramio.jpg. Tác giả: Nghiem DangVi. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-thoi-loi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b9/H%E1%BB%93_Th%E1%BB%9Bi_L%E1%BB%9Bi_%28An_H%E1%BA%A3i-L%C3%BD_S%C6%A1n-Qu%E1%BA%A3ng_Ng%C3%A3i%29_-_panoramio.jpg'
  );

-- Chùa Thiên Ấn | Tọa độ: OpenStreetMap node/6337041885
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Thi%C3%AAn_%E1%BA%A4n.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Thiên Ấn',
       'chua-thien-an',
       'Phường Trương Quang Trọng, Tỉnh Quảng Ngãi',
       'Chùa Thiên Ấn là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Trương Quang Trọng, Tỉnh Quảng Ngãi. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       15.1489290,
       108.8187085,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-thien-an'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-thien-an'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/dd/Ch%C3%B9a_Thi%C3%AAn_%E1%BA%A4n.jpg',
       'Chùa Thiên Ấn.jpg. Tác giả: Daoduyan09. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-thien-an'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/dd/Ch%C3%B9a_Thi%C3%AAn_%E1%BA%A4n.jpg'
  );

-- Thác Pa Sỹ | Tọa độ: OpenStreetMap node/4642006489
-- Ảnh: https://commons.wikimedia.org/wiki/File:Pa_S%C4%A9_Waterfall,_Mang_Den_Vietnam.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Pa Sỹ',
       'thac-pa-sy',
       'Xã Măng Đen, Tỉnh Quảng Ngãi',
       'Thác Pa Sỹ là địa điểm tham quan cảnh quan tự nhiên tại Xã Măng Đen, Tỉnh Quảng Ngãi. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       14.5970500,
       108.2566602,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'QNG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-pa-sy'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-pa-sy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d9/Pa_S%C4%A9_Waterfall%2C_Mang_Den_Vietnam.jpg',
       'Pa Sĩ Waterfall, Mang Den Vietnam.jpg. Tác giả: Weendang. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-pa-sy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d9/Pa_S%C4%A9_Waterfall%2C_Mang_Den_Vietnam.jpg'
  );

-- ===== GLA | Tỉnh Gia Lai | 12 địa điểm =====

-- Chùa Minh Thành | Tọa độ: Wikidata Q16480582
-- Ảnh: https://commons.wikimedia.org/wiki/File:Minh_Thanh_Temple_in_Pleiku.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Minh Thành',
       'chua-minh-thanh',
       'Phường Hội Phú, Tỉnh Gia Lai',
       'Chùa Minh Thành là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hội Phú, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.9660640,
       108.0062120,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-minh-thanh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-minh-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1b/Minh_Thanh_Temple_in_Pleiku.jpg',
       'Minh Thanh Temple in Pleiku.jpg. Tác giả: Genghiskhan. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-minh-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Minh_Thanh_Temple_in_Pleiku.jpg'
  );

-- Tháp Đôi (Quy Nhơn) | Tọa độ: Wikidata Q10825860
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A1p_%C4%90%C3%B4i,_Quy_Nh%C6%A1n_-_43083336701.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Đôi (Quy Nhơn)',
       'thap-doi-quy-nhon',
       'Phường Quy Nhơn, Tỉnh Gia Lai',
       'Tháp Đôi (Quy Nhơn) là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Quy Nhơn, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.7862534,
       109.2110825,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-doi-quy-nhon'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-doi-quy-nhon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/43/Th%C3%A1p_%C4%90%C3%B4i%2C_Quy_Nh%C6%A1n_-_43083336701.jpg',
       'Tháp Đôi, Quy Nhơn - 43083336701.jpg. Tác giả: Minh Khiem. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-doi-quy-nhon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/43/Th%C3%A1p_%C4%90%C3%B4i%2C_Quy_Nh%C6%A1n_-_43083336701.jpg'
  );

-- Tháp Bánh Ít | Tọa độ: Wikidata Q10825825
-- Ảnh: https://commons.wikimedia.org/wiki/File:0040323_Thap_Banh_It_complex,_Nhon_Hoa,_Binh_Dinh_Vietnam_001.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Bánh Ít',
       'thap-banh-it',
       'Xã Tuy Phước Bắc, Tỉnh Gia Lai',
       'Tháp Bánh Ít là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Tuy Phước Bắc, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.8684295,
       109.1351822,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-banh-it'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-banh-it'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/af/0040323_Thap_Banh_It_complex%2C_Nhon_Hoa%2C_Binh_Dinh_Vietnam_001.jpg',
       '0040323 Thap Banh It complex, Nhon Hoa, Binh Dinh Vietnam 001.jpg. Tác giả: Ms Sarah Welch. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-banh-it'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/af/0040323_Thap_Banh_It_complex%2C_Nhon_Hoa%2C_Binh_Dinh_Vietnam_001.jpg'
  );

-- Tháp Dương Long | Tọa độ: Wikidata Q10825838
-- Ảnh: https://commons.wikimedia.org/wiki/File:0040423_Thap_Duong_Long_Cham_tower_temples,_Hindu_trinity,_Binh_Dinh_Vietnam_003.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Dương Long',
       'thap-duong-long',
       'Xã Bình An, Tỉnh Gia Lai',
       'Tháp Dương Long là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Bình An, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.9249920,
       108.9903885,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-duong-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-duong-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/69/0040423_Thap_Duong_Long_Cham_tower_temples%2C_Hindu_trinity%2C_Binh_Dinh_Vietnam_003.jpg',
       '0040423 Thap Duong Long Cham tower temples, Hindu trinity, Binh Dinh Vietnam 003.jpg. Tác giả: Ms Sarah Welch. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-duong-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/69/0040423_Thap_Duong_Long_Cham_tower_temples%2C_Hindu_trinity%2C_Binh_Dinh_Vietnam_003.jpg'
  );

-- Tháp Cánh Tiên | Tọa độ: Wikidata Q10825837
-- Ảnh: https://commons.wikimedia.org/wiki/File:0040423_Thap_Canh_Tien_Cham_Hindu_temple,_Binh_Dinh_Vietnam_021.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Cánh Tiên',
       'thap-canh-tien',
       'Phường An Nhơn, Tỉnh Gia Lai',
       'Tháp Cánh Tiên là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường An Nhơn, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.9288070,
       109.0753400,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-canh-tien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-canh-tien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/25/0040423_Thap_Canh_Tien_Cham_Hindu_temple%2C_Binh_Dinh_Vietnam_021.jpg',
       '0040423 Thap Canh Tien Cham Hindu temple, Binh Dinh Vietnam 021.jpg. Tác giả: Ms Sarah Welch. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-canh-tien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/25/0040423_Thap_Canh_Tien_Cham_Hindu_temple%2C_Binh_Dinh_Vietnam_021.jpg'
  );

-- Tháp Bình Lâm | Tọa độ: Wikidata Q10825827
-- Ảnh: https://commons.wikimedia.org/wiki/File:0040423_Thap_Binh_Lam_Cham_Hindu_temple,_Phuoc_Hoa,_Binh_Dinh_Vietnam_016.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Bình Lâm',
       'thap-binh-lam',
       'Xã Tuy Phước Đông, Tỉnh Gia Lai',
       'Tháp Bình Lâm là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Tuy Phước Đông, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.8903040,
       109.1854851,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-binh-lam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-binh-lam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/de/0040423_Thap_Binh_Lam_Cham_Hindu_temple%2C_Phuoc_Hoa%2C_Binh_Dinh_Vietnam_016.jpg',
       '0040423 Thap Binh Lam Cham Hindu temple, Phuoc Hoa, Binh Dinh Vietnam 016.jpg. Tác giả: Ms Sarah Welch. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-binh-lam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/de/0040423_Thap_Binh_Lam_Cham_Hindu_temple%2C_Phuoc_Hoa%2C_Binh_Dinh_Vietnam_016.jpg'
  );

-- Ghềnh Ráng | Tọa độ: Wikidata Q136375007
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%C3%A3i_%C4%90%C3%A1_Tr%E1%BB%A9ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Ghềnh Ráng',
       'ghenh-rang',
       'Phường Quy Nhơn Nam, Tỉnh Gia Lai',
       'Ghềnh Ráng là địa điểm tham quan cảnh quan tự nhiên tại Phường Quy Nhơn Nam, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.7563680,
       109.2121305,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ghenh-rang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ghenh-rang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/da/B%C3%A3i_%C4%90%C3%A1_Tr%E1%BB%A9ng.jpg',
       'Bãi Đá Trứng.jpg. Tác giả: Thuydaonguyen. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ghenh-rang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/da/B%C3%A3i_%C4%90%C3%A1_Tr%E1%BB%A9ng.jpg'
  );

-- Bảo tàng Quang Trung | Tọa độ: Wikidata Q98137184
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%E1%BA%A3o_T%C3%A0ng_Quang_Trung.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Quang Trung',
       'bao-tang-quang-trung',
       'Xã Tây Sơn, Tỉnh Gia Lai',
       'Bảo tàng Quang Trung là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Xã Tây Sơn, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.9205833,
       108.9208333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-quang-trung'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-quang-trung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/43/B%E1%BA%A3o_T%C3%A0ng_Quang_Trung.JPG',
       'Bảo Tàng Quang Trung.JPG. Tác giả: Original uploader was Liftold at vi.wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-quang-trung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/43/B%E1%BA%A3o_T%C3%A0ng_Quang_Trung.JPG'
  );

-- Tháp Phú Lốc | Tọa độ: Wikidata Q10825851
-- Ảnh: https://commons.wikimedia.org/wiki/File:0040423_Thap_Phu_Loc,_Cham_Hindu_temple,_Nhon_Thanh_Vietnam_019.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Phú Lốc',
       'thap-phu-loc',
       'Phường An Nhơn Bắc, Tỉnh Gia Lai',
       'Tháp Phú Lốc là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường An Nhơn Bắc, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.9545800,
       109.0897250,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-phu-loc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-phu-loc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9f/0040423_Thap_Phu_Loc%2C_Cham_Hindu_temple%2C_Nhon_Thanh_Vietnam_019.jpg',
       '0040423 Thap Phu Loc, Cham Hindu temple, Nhon Thanh Vietnam 019.jpg. Tác giả: Ms Sarah Welch. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-phu-loc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9f/0040423_Thap_Phu_Loc%2C_Cham_Hindu_temple%2C_Nhon_Thanh_Vietnam_019.jpg'
  );

-- Thác K50 | Tọa độ: Wikidata Q138006377
-- Ảnh: https://commons.wikimedia.org/wiki/File:K50_Waterfall_Kon_Chu_Rang_Nature_Reserve_Gia_Lai_Vietnam.png | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác K50',
       'thac-k50',
       'Xã Sơn Lang, Tỉnh Gia Lai',
       'Thác K50 là địa điểm tham quan cảnh quan tự nhiên tại Xã Sơn Lang, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       14.5194444,
       108.6061111,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-k50'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-k50'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/04/K50_Waterfall_Kon_Chu_Rang_Nature_Reserve_Gia_Lai_Vietnam.png',
       'K50 Waterfall Kon Chu Rang Nature Reserve Gia Lai Vietnam.png. Tác giả: VinhNguyen.1257. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-k50'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/04/K50_Waterfall_Kon_Chu_Rang_Nature_Reserve_Gia_Lai_Vietnam.png'
  );

-- Nhà thờ chính tòa Quy Nhơn | Tọa độ: Wikidata Q16480544
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Qui_Nh%C6%A1n_-_n%C4%83m_2021.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Quy Nhơn',
       'nha-tho-chinh-toa-quy-nhon',
       'Phường Quy Nhơn, Tỉnh Gia Lai',
       'Nhà thờ chính tòa Quy Nhơn là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Quy Nhơn, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.7753547,
       109.2350023,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-quy-nhon'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-quy-nhon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ef/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Qui_Nh%C6%A1n_-_n%C4%83m_2021.jpg',
       'Nhà thờ Chính tòa Qui Nhơn - năm 2021.jpg. Tác giả: Leemyongpak. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-quy-nhon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ef/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Qui_Nh%C6%A1n_-_n%C4%83m_2021.jpg'
  );

-- Biển Hồ | Tọa độ: OpenStreetMap node/3600339699
-- Ảnh: https://commons.wikimedia.org/wiki/File:Bi%E1%BB%83n_H%E1%BB%93_-_Pleiku,_Gia_Lai,_Vi%E1%BB%87t_Nam.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Biển Hồ',
       'bien-ho',
       'Xã Biển Hồ, Tỉnh Gia Lai',
       'Biển Hồ là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Biển Hồ, Tỉnh Gia Lai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       14.0395502,
       107.9995095,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'GLA'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bien-ho'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'bien-ho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/da/Bi%E1%BB%83n_H%E1%BB%93_-_Pleiku%2C_Gia_Lai%2C_Vi%E1%BB%87t_Nam.jpg',
       'Biển Hồ - Pleiku, Gia Lai, Việt Nam.jpg. Tác giả: Pxchanh. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bien-ho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/da/Bi%E1%BB%83n_H%E1%BB%93_-_Pleiku%2C_Gia_Lai%2C_Vi%E1%BB%87t_Nam.jpg'
  );

-- ===== KHO | Tỉnh Khánh Hòa | 12 địa điểm =====

-- Chùa Long Sơn (Nha Trang) | Tọa độ: Wikidata Q2277986
-- Ảnh: https://commons.wikimedia.org/wiki/File:Vietnam_2007_633.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Long Sơn (Nha Trang)',
       'chua-long-son-nha-trang',
       'Phường Tây Nha Trang, Tỉnh Khánh Hòa',
       'Chùa Long Sơn (Nha Trang) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Tây Nha Trang, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.2516010,
       109.1807650,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-long-son-nha-trang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-long-son-nha-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/9e/Vietnam_2007_633.jpg',
       'Vietnam 2007 633.jpg. Tác giả: Jame Healy. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-long-son-nha-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/9e/Vietnam_2007_633.jpg'
  );

-- Nhà thờ Núi | Tọa độ: Wikidata Q2942901
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ntct3.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Núi',
       'nha-tho-nui',
       'Phường Nha Trang, Tỉnh Khánh Hòa',
       'Nhà thờ Núi là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Nha Trang, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.2467700,
       109.1881300,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-nui'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-nui'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0f/Ntct3.jpg',
       'Ntct3.jpg. Tác giả: Ngocquang2502. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-nui'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0f/Ntct3.jpg'
  );

-- Vịnh Nha Trang | Tọa độ: Wikidata Q110718456
-- Ảnh: https://commons.wikimedia.org/wiki/File:Arriving_in_Nha_Trang_-_Vietnam.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vịnh Nha Trang',
       'vinh-nha-trang',
       'Tỉnh Khánh Hòa',
       'Vịnh Nha Trang là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.2500000,
       109.2000000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vinh-nha-trang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vinh-nha-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3e/Arriving_in_Nha_Trang_-_Vietnam.jpg',
       'Arriving in Nha Trang - Vietnam.jpg. Tác giả: bvi4092. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vinh-nha-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3e/Arriving_in_Nha_Trang_-_Vietnam.jpg'
  );

-- Tháp Po Rome | Tọa độ: Wikidata Q9396545
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A1p_Po_Rome,_Ninh_Thu%E1%BA%ADn.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Po Rome',
       'thap-po-rome',
       'Xã Phước Hữu, Tỉnh Khánh Hòa',
       'Tháp Po Rome là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Phước Hữu, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.5014400,
       108.8657060,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-po-rome'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-po-rome'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/23/Th%C3%A1p_Po_Rome%2C_Ninh_Thu%E1%BA%ADn.JPG',
       'Tháp Po Rome, Ninh Thuận.JPG. Tác giả: Dongson*vmvn at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-po-rome'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/23/Th%C3%A1p_Po_Rome%2C_Ninh_Thu%E1%BA%ADn.JPG'
  );

-- Vườn quốc gia Núi Chúa | Tọa độ: Wikidata Q1320113
-- Ảnh: https://commons.wikimedia.org/wiki/File:Turtle_Nesting_Beach,_Nui_Chua_National_Park.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Núi Chúa',
       'vuon-quoc-gia-nui-chua',
       'Xã Vĩnh Hải, Tỉnh Khánh Hòa',
       'Vườn quốc gia Núi Chúa là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Vĩnh Hải, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.7002778,
       109.1527778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-nui-chua'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-nui-chua'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c0/Turtle_Nesting_Beach%2C_Nui_Chua_National_Park.jpg',
       'Turtle Nesting Beach, Nui Chua National Park.jpg. Tác giả: Suriya Vij. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-nui-chua'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c0/Turtle_Nesting_Beach%2C_Nui_Chua_National_Park.jpg'
  );

-- Vịnh Vĩnh Hy | Tọa độ: Wikidata Q31874918
-- Ảnh: https://commons.wikimedia.org/wiki/File:Vinh_hy_bay.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vịnh Vĩnh Hy',
       'vinh-vinh-hy',
       'Xã Vĩnh Hải, Tỉnh Khánh Hòa',
       'Vịnh Vĩnh Hy là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Xã Vĩnh Hải, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.7166667,
       109.2000000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vinh-vinh-hy'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vinh-vinh-hy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/78/Vinh_hy_bay.jpg',
       'Vinh hy bay.jpg. Tác giả: Karel Bilek. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vinh-vinh-hy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/78/Vinh_hy_bay.jpg'
  );

-- Vườn quốc gia Phước Bình | Tọa độ: Wikidata Q692472
-- Ảnh: https://commons.wikimedia.org/wiki/File:Phuoc_Binh_from_National_Parks_office.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Phước Bình',
       'vuon-quoc-gia-phuoc-binh',
       'Xã Bác Ái Tây, Tỉnh Khánh Hòa',
       'Vườn quốc gia Phước Bình là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Bác Ái Tây, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.0711111,
       108.7505556,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-phuoc-binh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-phuoc-binh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ef/Phuoc_Binh_from_National_Parks_office.jpg',
       'Phuoc Binh from National Parks office.jpg. Tác giả: Sv00. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-phuoc-binh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ef/Phuoc_Binh_from_National_Parks_office.jpg'
  );

-- Tháp Bà Ponagar | Tọa độ: Wikidata Q600269
-- Ảnh: https://commons.wikimedia.org/wiki/File:04052023_Ponagar_Hindu_temples_complex,_Nha_Trang_Vietnam_-_240.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Bà Ponagar',
       'thap-ba-ponagar',
       'Phường Bắc Nha Trang, Tỉnh Khánh Hòa',
       'Tháp Bà Ponagar là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Bắc Nha Trang, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.2652778,
       109.1955556,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-ba-ponagar'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-ba-ponagar'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b1/04052023_Ponagar_Hindu_temples_complex%2C_Nha_Trang_Vietnam_-_240.jpg',
       '04052023 Ponagar Hindu temples complex, Nha Trang Vietnam - 240.jpg. Tác giả: Ms Sarah Welch. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-ba-ponagar'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b1/04052023_Ponagar_Hindu_temples_complex%2C_Nha_Trang_Vietnam_-_240.jpg'
  );

-- Tháp Hòa Lai | Tọa độ: Wikidata Q10825842
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A1p_H%C3%B2a_Lai,_Ninh_Thu%E1%BA%ADn.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Hòa Lai',
       'thap-hoa-lai',
       'Xã Thuận Bắc, Tỉnh Khánh Hòa',
       'Tháp Hòa Lai là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Thuận Bắc, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.6763780,
       109.0360530,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-hoa-lai'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-hoa-lai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/42/Th%C3%A1p_H%C3%B2a_Lai%2C_Ninh_Thu%E1%BA%ADn.JPG',
       'Tháp Hòa Lai, Ninh Thuận.JPG. Tác giả: Original uploader was Dongson*vmvn at vi.wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-hoa-lai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/42/Th%C3%A1p_H%C3%B2a_Lai%2C_Ninh_Thu%E1%BA%ADn.JPG'
  );

-- Viện Hải dương học | Tọa độ: OpenStreetMap node/6105180301
-- Ảnh: https://commons.wikimedia.org/wiki/File:H%E1%BA%A3i_d%C6%B0%C6%A1ng_h%E1%BB%8Dc_Nha_Trang.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Viện Hải dương học',
       'vien-hai-duong-hoc',
       'Phường Nha Trang, Tỉnh Khánh Hòa',
       'Viện Hải dương học là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Nha Trang, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.2079722,
       109.2138885,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vien-hai-duong-hoc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'vien-hai-duong-hoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/28/H%E1%BA%A3i_d%C6%B0%C6%A1ng_h%E1%BB%8Dc_Nha_Trang.jpg',
       'Hải dương học Nha Trang.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'vien-hai-duong-hoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/28/H%E1%BA%A3i_d%C6%B0%C6%A1ng_h%E1%BB%8Dc_Nha_Trang.jpg'
  );

-- Hòn Chồng | Tọa độ: OpenStreetMap way/126480383
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hon_Chong_from_Co_Tien_beach.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hòn Chồng',
       'hon-chong',
       'Phường Bắc Nha Trang, Tỉnh Khánh Hòa',
       'Hòn Chồng là địa điểm tham quan cảnh quan và thiên nhiên tại Phường Bắc Nha Trang, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.2744037,
       109.2001796,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hon-chong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'hon-chong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c7/Hon_Chong_from_Co_Tien_beach.JPG',
       'Hon Chong from Co Tien beach.JPG. Tác giả: Vinhtantran. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hon-chong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c7/Hon_Chong_from_Co_Tien_beach.JPG'
  );

-- Thác Chapơr | Tọa độ: OpenStreetMap node/14492073084
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A1c_Chapor.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Chapơr',
       'thac-chapor',
       'Xã Bác Ái Tây, Tỉnh Khánh Hòa',
       'Thác Chapơr là địa điểm tham quan cảnh quan tự nhiên tại Xã Bác Ái Tây, Tỉnh Khánh Hòa. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.9348341,
       108.8103474,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'KHO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-chapor'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-chapor'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ef/Th%C3%A1c_Chapor.jpg',
       'Thác Chapor.jpg. Tác giả: Kinkyoii. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-chapor'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ef/Th%C3%A1c_Chapor.jpg'
  );

-- ===== DLK | Tỉnh Đắk Lắk | 11 địa điểm =====

-- Hồ Lắk | Tọa độ: Wikidata Q10771975
-- Ảnh: https://commons.wikimedia.org/wiki/File:LakLake.jpg | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Lắk',
       'ho-lak',
       'Xã Liên Sơn Lắk, Tỉnh Đắk Lắk',
       'Hồ Lắk là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Liên Sơn Lắk, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.4225000,
       108.1800000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-lak'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-lak'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/07/LakLake.jpg',
       'LakLake.jpg. Tác giả: User:Doron. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-lak'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/07/LakLake.jpg'
  );

-- Vườn quốc gia Yok Đôn | Tọa độ: Wikidata Q286546
-- Ảnh: https://commons.wikimedia.org/wiki/File:Yokdon7.JPG | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Yok Đôn',
       'vuon-quoc-gia-yok-don',
       'Xã Buôn Đôn, Tỉnh Đắk Lắk',
       'Vườn quốc gia Yok Đôn là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Buôn Đôn, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.8038000,
       107.6710000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-yok-don'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-yok-don'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/8b/Yokdon7.JPG',
       'Yokdon7.JPG. Tác giả: Đỗ Tuấn Hưng. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-yok-don'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8b/Yokdon7.JPG'
  );

-- Gành Đá Đĩa | Tọa độ: Wikidata Q20984274
-- Ảnh: https://commons.wikimedia.org/wiki/File:G%C3%A0nh_%C4%90%C3%A1_%C4%90%C4%A9a_-_Ph%C3%BA_Y%C3%AAn.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Gành Đá Đĩa',
       'ganh-da-dia',
       'Xã Tuy An Đông, Tỉnh Đắk Lắk',
       'Gành Đá Đĩa là địa điểm tham quan cảnh quan tự nhiên tại Xã Tuy An Đông, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.3350000,
       109.2980000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ganh-da-dia'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ganh-da-dia'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/00/G%C3%A0nh_%C4%90%C3%A1_%C4%90%C4%A9a_-_Ph%C3%BA_Y%C3%AAn.jpg',
       'Gành Đá Đĩa - Phú Yên.jpg. Tác giả: Đông Hồ. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ganh-da-dia'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/00/G%C3%A0nh_%C4%90%C3%A1_%C4%90%C4%A9a_-_Ph%C3%BA_Y%C3%AAn.jpg'
  );

-- Đầm Ô Loan | Tọa độ: Wikidata Q10839685
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BA%A7m_%C3%94_Loan,_An_Hi%E1%BB%87p,_Tuy_An,_Ph%C3%BA_Y%C3%AAn.jpeg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đầm Ô Loan',
       'dam-o-loan',
       'Xã Ô Loan, Tỉnh Đắk Lắk',
       'Đầm Ô Loan là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Ô Loan, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.2787220,
       109.2701390,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dam-o-loan'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'dam-o-loan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/70/%C4%90%E1%BA%A7m_%C3%94_Loan%2C_An_Hi%E1%BB%87p%2C_Tuy_An%2C_Ph%C3%BA_Y%C3%AAn.jpeg',
       'Đầm Ô Loan, An Hiệp, Tuy An, Phú Yên.jpeg. Tác giả: Linhcandng ( thảo luận ). Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dam-o-loan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/70/%C4%90%E1%BA%A7m_%C3%94_Loan%2C_An_Hi%E1%BB%87p%2C_Tuy_An%2C_Ph%C3%BA_Y%C3%AAn.jpeg'
  );

-- Vịnh Xuân Đài | Tọa độ: Wikidata Q10834229
-- Ảnh: https://commons.wikimedia.org/wiki/File:Xuan_Dai_Bay,_Phu_Yen,_Vietnam.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vịnh Xuân Đài',
       'vinh-xuan-dai',
       'Tỉnh Đắk Lắk',
       'Vịnh Xuân Đài là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.4150000,
       109.2491667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vinh-xuan-dai'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vinh-xuan-dai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b9/Xuan_Dai_Bay%2C_Phu_Yen%2C_Vietnam.JPG',
       'Xuan Dai Bay, Phu Yen, Vietnam.JPG. Tác giả: Nguyễn Đông Sơn at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vinh-xuan-dai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b9/Xuan_Dai_Bay%2C_Phu_Yen%2C_Vietnam.JPG'
  );

-- Mũi Đại Lãnh | Tọa độ: Wikidata Q10796335
-- Ảnh: https://commons.wikimedia.org/wiki/File:Mui_Dien_Cape.png | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Mũi Đại Lãnh',
       'mui-dai-lanh',
       'Xã Hòa Xuân, Tỉnh Đắk Lắk',
       'Mũi Đại Lãnh là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Xã Hòa Xuân, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.8964900,
       109.4569600,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'mui-dai-lanh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'mui-dai-lanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d9/Mui_Dien_Cape.png',
       'Mui Dien Cape.png. Tác giả: Cuong Tran. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'mui-dai-lanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d9/Mui_Dien_Cape.png'
  );

-- Nhà thờ Mằng Lăng | Tọa độ: Wikidata Q10800893
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_M%E1%BA%B1ng_L%C4%83ng_-_Ph%C3%BA_Y%C3%AAn.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Mằng Lăng',
       'nha-tho-mang-lang',
       'Xã Tuy An Đông, Tỉnh Đắk Lắk',
       'Nhà thờ Mằng Lăng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Tuy An Đông, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.3342000,
       109.2260000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-mang-lang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-mang-lang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ec/Nh%C3%A0_th%E1%BB%9D_M%E1%BA%B1ng_L%C4%83ng_-_Ph%C3%BA_Y%C3%AAn.jpg',
       'Nhà thờ Mằng Lăng - Phú Yên.jpg. Tác giả: Đông Hồ. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-mang-lang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ec/Nh%C3%A0_th%E1%BB%9D_M%E1%BA%B1ng_L%C4%83ng_-_Ph%C3%BA_Y%C3%AAn.jpg'
  );

-- Tháp Nhạn | Tọa độ: Wikidata Q10825850
-- Ảnh: https://commons.wikimedia.org/wiki/File:Thap_Nhan_Hindu_temple,_Tuy_Hoa,_Phu_Yen_province,_Vietnam_15.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Nhạn',
       'thap-nhan',
       'Phường Tuy Hòa, Tỉnh Đắk Lắk',
       'Tháp Nhạn là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Tuy Hòa, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.0824700,
       109.3018010,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-nhan'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-nhan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e3/Thap_Nhan_Hindu_temple%2C_Tuy_Hoa%2C_Phu_Yen_province%2C_Vietnam_15.jpg',
       'Thap Nhan Hindu temple, Tuy Hoa, Phu Yen province, Vietnam 15.jpg. Tác giả: Ms Sarah Welch. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-nhan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e3/Thap_Nhan_Hindu_temple%2C_Tuy_Hoa%2C_Phu_Yen_province%2C_Vietnam_15.jpg'
  );

-- Tháp Yang Prong | Tọa độ: Wikidata Q10825856
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A1p_Yang_Prong.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Yang Prong',
       'thap-yang-prong',
       'Xã Ea Rốk, Tỉnh Đắk Lắk',
       'Tháp Yang Prong là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Ea Rốk, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       13.2098980,
       107.8308470,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-yang-prong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-yang-prong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/eb/Th%C3%A1p_Yang_Prong.jpg',
       'Tháp Yang Prong.jpg. Tác giả: [Tycho] talk , http://shansov.net. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-yang-prong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/eb/Th%C3%A1p_Yang_Prong.jpg'
  );

-- Nhà thờ chính tòa Buôn Ma Thuột | Tọa độ: Wikidata Q20026052
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_t%C3%B2a_Ban_Ma_Thu%E1%BB%99t.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Buôn Ma Thuột',
       'nha-tho-chinh-toa-buon-ma-thuot',
       'Phường Buôn Ma Thuột, Tỉnh Đắk Lắk',
       'Nhà thờ chính tòa Buôn Ma Thuột là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Buôn Ma Thuột, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.6805600,
       108.0450600,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-buon-ma-thuot'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-buon-ma-thuot'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6d/Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_t%C3%B2a_Ban_Ma_Thu%E1%BB%99t.jpg',
       'Nhà thờ chính tòa Ban Ma Thuột.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-buon-ma-thuot'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_t%C3%B2a_Ban_Ma_Thu%E1%BB%99t.jpg'
  );

-- Bảo tàng Đắk Lắk | Tọa độ: OpenStreetMap way/239932350
-- Ảnh: https://commons.wikimedia.org/wiki/File:Baotang05.JPG | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Đắk Lắk',
       'bao-tang-dak-lak',
       'Phường Buôn Ma Thuột, Tỉnh Đắk Lắk',
       'Bảo tàng Đắk Lắk là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Buôn Ma Thuột, Tỉnh Đắk Lắk. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.6760373,
       108.0421189,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DLK'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-dak-lak'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-dak-lak'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d2/Baotang05.JPG',
       'Baotang05.JPG. Tác giả: Đỗ Tuấn Hưng. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-dak-lak'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d2/Baotang05.JPG'
  );

-- ===== LDG | Tỉnh Lâm Đồng | 12 địa điểm =====

-- Hồ Xuân Hương (Đà Lạt) | Tọa độ: Wikidata Q10772055
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ho_Xuan_Huong_-_Huy_Phuong_1.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Xuân Hương (Đà Lạt)',
       'ho-xuan-huong-da-lat',
       'Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng',
       'Hồ Xuân Hương (Đà Lạt) là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.9418450,
       108.4468350,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-xuan-huong-da-lat'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-xuan-huong-da-lat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/91/Ho_Xuan_Huong_-_Huy_Phuong_1.jpg',
       'Ho Xuan Huong - Huy Phuong 1.jpg. Tác giả: Trần Huy Phương. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-xuan-huong-da-lat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/91/Ho_Xuan_Huong_-_Huy_Phuong_1.jpg'
  );

-- Hồ Tuyền Lâm | Tọa độ: Wikidata Q10772031
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tuyen_Lam_Lake_01.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hồ Tuyền Lâm',
       'ho-tuyen-lam',
       'Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng',
       'Hồ Tuyền Lâm là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.8930000,
       108.4250000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ho-tuyen-lam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ho-tuyen-lam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d5/Tuyen_Lam_Lake_01.jpg',
       'Tuyen Lam Lake 01.jpg. Tác giả: Diane Selwyn. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'ho-tuyen-lam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d5/Tuyen_Lam_Lake_01.jpg'
  );

-- Núi Lang Biang | Tọa độ: Wikidata Q3217169
-- Ảnh: https://commons.wikimedia.org/wiki/File:Lang_biang_au_mois_d%27ao%C3%BBt.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Núi Lang Biang',
       'nui-lang-biang',
       'Phường Lang Biang - Đà Lạt, Tỉnh Lâm Đồng',
       'Núi Lang Biang là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Phường Lang Biang - Đà Lạt, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       12.0472222,
       108.4400000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nui-lang-biang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'nui-lang-biang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c0/Lang_biang_au_mois_d%27ao%C3%BBt.jpg',
       'Lang biang au mois d''août.jpg. Tác giả: Liangu. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nui-lang-biang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c0/Lang_biang_au_mois_d%27ao%C3%BBt.jpg'
  );

-- Thác Datanla | Tọa độ: Wikidata Q10825643
-- Ảnh: https://commons.wikimedia.org/wiki/File:Datanla_Waterfall_1.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Datanla',
       'thac-datanla',
       'Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng',
       'Thác Datanla là địa điểm tham quan cảnh quan tự nhiên tại Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.9015833,
       108.4487500,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-datanla'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-datanla'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/8d/Datanla_Waterfall_1.jpg',
       'Datanla Waterfall 1.jpg. Tác giả: Du Tran. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-datanla'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8d/Datanla_Waterfall_1.jpg'
  );

-- Thiền viện Trúc Lâm (Đà Lạt) | Tọa độ: Wikidata Q7847137
-- Ảnh: https://commons.wikimedia.org/wiki/File:A_rotating_ball_at_at_Truc_Lam_Monastery,_Da_Lat,_Vietnam.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thiền viện Trúc Lâm (Đà Lạt)',
       'thien-vien-truc-lam-da-lat',
       'Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng',
       'Thiền viện Trúc Lâm (Đà Lạt) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.9025000,
       108.4360000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thien-vien-truc-lam-da-lat'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thien-vien-truc-lam-da-lat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/26/A_rotating_ball_at_at_Truc_Lam_Monastery%2C_Da_Lat%2C_Vietnam.jpg',
       'A rotating ball at at Truc Lam Monastery, Da Lat, Vietnam.jpg. Tác giả: Magicknight94. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thien-vien-truc-lam-da-lat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/26/A_rotating_ball_at_at_Truc_Lam_Monastery%2C_Da_Lat%2C_Vietnam.jpg'
  );

-- Ga Đà Lạt | Tọa độ: Wikidata Q3096348
-- Ảnh: https://commons.wikimedia.org/wiki/File:Da_Lat_train_station_37.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Ga Đà Lạt',
       'ga-da-lat',
       'Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng',
       'Ga Đà Lạt là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Xuân Hương - Đà Lạt, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.9420000,
       108.4550000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ga-da-lat'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'ga-da-lat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/2f/Da_Lat_train_station_37.jpg',
       'Da Lat train station 37.jpg. Tác giả: Diane Selwyn. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ga-da-lat'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/2f/Da_Lat_train_station_37.jpg'
  );

-- Chùa Linh Phước | Tọa độ: Wikidata Q10748461
-- Ảnh: https://commons.wikimedia.org/wiki/File:Da_Lat_-_Linh_Phuoc_Temple_03.jpg | Giấy phép: https://creativecommons.org/licenses/by/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Linh Phước',
       'chua-linh-phuoc',
       'Phường Xuân Trường - Đà Lạt, Tỉnh Lâm Đồng',
       'Chùa Linh Phước là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Xuân Trường - Đà Lạt, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.9442833,
       108.4995000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-linh-phuoc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-linh-phuoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/ba/Da_Lat_-_Linh_Phuoc_Temple_03.jpg',
       'Da Lat - Linh Phuoc Temple 03.jpg. Tác giả: P. Hughes. Giấy phép: CC BY 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-linh-phuoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/ba/Da_Lat_-_Linh_Phuoc_Temple_03.jpg'
  );

-- Thác Pongour | Tọa độ: Wikidata Q10825668
-- Ảnh: https://commons.wikimedia.org/wiki/File:Pongour_Falls_(6226122698).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Pongour',
       'thac-pongour',
       'Xã Tân Hội, Tỉnh Lâm Đồng',
       'Thác Pongour là địa điểm tham quan cảnh quan tự nhiên tại Xã Tân Hội, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.6875000,
       108.2650000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-pongour'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-pongour'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/84/Pongour_Falls_%286226122698%29.jpg',
       'Pongour Falls (6226122698).jpg. Tác giả: Arian Zwegers. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-pongour'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/84/Pongour_Falls_%286226122698%29.jpg'
  );

-- Bàu Trắng | Tọa độ: Wikidata Q10742166
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%C3%A0u_Tr%E1%BA%AFng_(28680306740).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bàu Trắng',
       'bau-trang',
       'Xã Hòa Thắng, Tỉnh Lâm Đồng',
       'Bàu Trắng là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Xã Hòa Thắng, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.0666667,
       108.4166667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bau-trang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'bau-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/96/B%C3%A0u_Tr%E1%BA%AFng_%2828680306740%29.jpg',
       'Bàu Trắng (28680306740).jpg. Tác giả: Hưng Hồ Bá from 08 Bạch Đằng TP Huế, Việt Nam. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bau-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/96/B%C3%A0u_Tr%E1%BA%AFng_%2828680306740%29.jpg'
  );

-- Mũi Né | Tọa độ: Wikidata Q1317125
-- Ảnh: https://commons.wikimedia.org/wiki/File:Mui_Ne2.jpg | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Mũi Né',
       'mui-ne',
       'Phường Mũi Né, Tỉnh Lâm Đồng',
       'Mũi Né là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Phường Mũi Né, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9819992,
       108.2511830,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'mui-ne'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'mui-ne'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6f/Mui_Ne2.jpg',
       'Mui Ne2.jpg. Tác giả: MikeRussia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'mui-ne'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6f/Mui_Ne2.jpg'
  );

-- Tháp Po Sah Inư | Tọa độ: Wikidata Q10825853
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A1p_Po_Sah_Inu,_Phan_Thi%E1%BA%BFt,_B%C3%ACnh_Thu%E1%BA%ADn.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp Po Sah Inư',
       'thap-po-sah-inu',
       'Phường Phú Thủy, Tỉnh Lâm Đồng',
       'Tháp Po Sah Inư là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Phú Thủy, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9359470,
       108.1461730,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-po-sah-inu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-po-sah-inu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/fe/Th%C3%A1p_Po_Sah_Inu%2C_Phan_Thi%E1%BA%BFt%2C_B%C3%ACnh_Thu%E1%BA%ADn.JPG',
       'Tháp Po Sah Inu, Phan Thiết, Bình Thuận.JPG. Tác giả: Dongson*vmvn at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-po-sah-inu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fe/Th%C3%A1p_Po_Sah_Inu%2C_Phan_Thi%E1%BA%BFt%2C_B%C3%ACnh_Thu%E1%BA%ADn.JPG'
  );

-- Mũi Kê Gà | Tọa độ: Wikidata Q10796330
-- Ảnh: https://commons.wikimedia.org/wiki/File:H%E1%BA%A3i_%C4%91%C4%83ng_K%C3%AA_G%C3%A0_(nh%C3%ACn_t%E1%BB%AB_xa).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Mũi Kê Gà',
       'mui-ke-ga',
       'Xã Tân Thành, Tỉnh Lâm Đồng',
       'Mũi Kê Gà là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Xã Tân Thành, Tỉnh Lâm Đồng. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.7002778,
       107.9925000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'LDG'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'mui-ke-ga'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'mui-ke-ga'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/8e/H%E1%BA%A3i_%C4%91%C4%83ng_K%C3%AA_G%C3%A0_%28nh%C3%ACn_t%E1%BB%AB_xa%29.jpg',
       'Hải đăng Kê Gà (nhìn từ xa).jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'mui-ke-ga'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/8e/H%E1%BA%A3i_%C4%91%C4%83ng_K%C3%AA_G%C3%A0_%28nh%C3%ACn_t%E1%BB%AB_xa%29.jpg'
  );

-- ===== DNI | Tỉnh Đồng Nai | 9 địa điểm =====

-- Vườn quốc gia Cát Tiên | Tọa độ: Wikidata Q1421202
-- Ảnh: https://commons.wikimedia.org/wiki/File:Cat_Tien_National_Park,_Vietnam.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Cát Tiên',
       'vuon-quoc-gia-cat-tien',
       'Xã Phú Lý, Tỉnh Đồng Nai',
       'Vườn quốc gia Cát Tiên là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Phú Lý, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.3472222,
       107.1513889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-cat-tien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-cat-tien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/18/Cat_Tien_National_Park%2C_Vietnam.jpg',
       'Cat Tien National Park, Vietnam.jpg. Tác giả: Vyacheslav Argenberg. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-cat-tien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/18/Cat_Tien_National_Park%2C_Vietnam.jpg'
  );

-- Thác Giang Điền | Tọa độ: Wikidata Q10825653
-- Ảnh: https://commons.wikimedia.org/wiki/File:Giang_Dien_Waterfall.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thác Giang Điền',
       'thac-giang-dien',
       'Xã Trảng Bom, Tỉnh Đồng Nai',
       'Thác Giang Điền là địa điểm tham quan cảnh quan tự nhiên tại Xã Trảng Bom, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9216730,
       106.9833570,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thac-giang-dien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'thac-giang-dien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/61/Giang_Dien_Waterfall.JPG',
       'Giang Dien Waterfall.JPG. Tác giả: Prenn. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thac-giang-dien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/61/Giang_Dien_Waterfall.JPG'
  );

-- Núi Chứa Chan | Tọa độ: Wikidata Q2092726
-- Ảnh: https://commons.wikimedia.org/wiki/File:Chua_Chan_mount..JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Núi Chứa Chan',
       'nui-chua-chan',
       'Xã Xuân Lộc, Tỉnh Đồng Nai',
       'Núi Chứa Chan là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Xuân Lộc, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9386100,
       107.3763900,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nui-chua-chan'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'nui-chua-chan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0f/Chua_Chan_mount..JPG',
       'Chua Chan mount..JPG. Tác giả: Cheers!. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nui-chua-chan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0f/Chua_Chan_mount..JPG'
  );

-- Văn miếu Trấn Biên | Tọa độ: Wikidata Q10833486
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_V%C4%83n_mi%E1%BA%BFu_Tr%E1%BA%A5n_Bi%C3%AAn.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Văn miếu Trấn Biên',
       'van-mieu-tran-bien',
       'Phường Trấn Biên, Tỉnh Đồng Nai',
       'Văn miếu Trấn Biên là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Trấn Biên, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9648000,
       106.8015000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'van-mieu-tran-bien'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'van-mieu-tran-bien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/85/Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_V%C4%83n_mi%E1%BA%BFu_Tr%E1%BA%A5n_Bi%C3%AAn.jpg',
       'Nhà thờ chính Văn miếu Trấn Biên.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'van-mieu-tran-bien'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/85/Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_V%C4%83n_mi%E1%BA%BFu_Tr%E1%BA%A5n_Bi%C3%AAn.jpg'
  );

-- Núi Bà Rá | Tọa độ: Wikidata Q5004767
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%C3%A1p_Treo_B%C3%A0_R%C3%A1_-_panoramio_(1).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Núi Bà Rá',
       'nui-ba-ra',
       'Phường Phước Long, Tỉnh Đồng Nai',
       'Núi Bà Rá là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Phường Phước Long, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.8171200,
       106.9999300,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nui-ba-ra'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'nui-ba-ra'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ed/C%C3%A1p_Treo_B%C3%A0_R%C3%A1_-_panoramio_%281%29.jpg',
       'Cáp Treo Bà Rá - panoramio (1).jpg. Tác giả: Lam Tr Th. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nui-ba-ra'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ed/C%C3%A1p_Treo_B%C3%A0_R%C3%A1_-_panoramio_%281%29.jpg'
  );

-- Nhà thờ chính tòa Xuân Lộc | Tọa độ: Wikidata Q86010738
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_Xu%C3%A2n_L%E1%BB%99c.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Xuân Lộc',
       'nha-tho-chinh-toa-xuan-loc',
       'Phường Long Khánh, Tỉnh Đồng Nai',
       'Nhà thờ chính tòa Xuân Lộc là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Long Khánh, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9316900,
       107.2434400,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-xuan-loc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-xuan-loc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/69/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_Xu%C3%A2n_L%E1%BB%99c.jpg',
       'Nhà thờ Chính tòa Giáo phận Xuân Lộc.jpg. Tác giả: Maynardnguyen. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-xuan-loc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/69/Nh%C3%A0_th%E1%BB%9D_Ch%C3%ADnh_t%C3%B2a_Gi%C3%A1o_ph%E1%BA%ADn_Xu%C3%A2n_L%E1%BB%99c.jpg'
  );

-- Bảo tàng Đồng Nai | Tọa độ: Wikidata Q112648602
-- Ảnh: https://commons.wikimedia.org/wiki/File:Dong_Nai_Museum_facade.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Đồng Nai',
       'bao-tang-dong-nai',
       'Phường Tân Triều, Tỉnh Đồng Nai',
       'Bảo tàng Đồng Nai là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Tân Triều, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9584578,
       106.8296225,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-dong-nai'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-dong-nai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ea/Dong_Nai_Museum_facade.jpg',
       'Dong Nai Museum facade.jpg. Tác giả: Hoangkid. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-dong-nai'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ea/Dong_Nai_Museum_facade.jpg'
  );

-- Đình Tân Lân | Tọa độ: OpenStreetMap way/1039325531
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%C3%ACnh_T%C3%A2n_L%C3%A2n.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đình Tân Lân',
       'dinh-tan-lan',
       'Phường Trấn Biên, Tỉnh Đồng Nai',
       'Đình Tân Lân là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Trấn Biên, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9473326,
       106.8117424,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-tan-lan'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dinh-tan-lan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c7/%C4%90%C3%ACnh_T%C3%A2n_L%C3%A2n.jpg',
       'Đình Tân Lân.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-tan-lan'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c7/%C4%90%C3%ACnh_T%C3%A2n_L%C3%A2n.jpg'
  );

-- Khu du lịch Bửu Long | Tọa độ: OpenStreetMap node/8997660585
-- Ảnh: https://commons.wikimedia.org/wiki/File:H%E1%BB%93_Long_%E1%BA%A8n_-_10398247865.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu du lịch Bửu Long',
       'khu-du-lich-buu-long',
       'Phường Trấn Biên, Tỉnh Đồng Nai',
       'Khu du lịch Bửu Long là địa điểm tham quan cảnh quan và thiên nhiên tại Phường Trấn Biên, Tỉnh Đồng Nai. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9614672,
       106.7898177,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-du-lich-buu-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('vui-choi', 'check-in')
WHERE d.slug = 'khu-du-lich-buu-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/a2/H%E1%BB%93_Long_%E1%BA%A8n_-_10398247865.jpg',
       'Hồ Long Ẩn - 10398247865.jpg. Tác giả: Bem photography:. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-du-lich-buu-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a2/H%E1%BB%93_Long_%E1%BA%A8n_-_10398247865.jpg'
  );

-- ===== HCM | Thành phố Hồ Chí Minh | 12 địa điểm =====

-- Dinh Độc Lập | Tọa độ: Wikidata Q933384
-- Ảnh: https://commons.wikimedia.org/wiki/File:20190923_Independence_Palace-10.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Dinh Độc Lập',
       'dinh-doc-lap',
       'Phường Bến Thành, Thành phố Hồ Chí Minh',
       'Dinh Độc Lập là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Bến Thành, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.7770500,
       106.6953700,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-doc-lap'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dinh-doc-lap'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/7d/20190923_Independence_Palace-10.jpg',
       '20190923 Independence Palace-10.jpg. Tác giả: Balon Greyjoy. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-doc-lap'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7d/20190923_Independence_Palace-10.jpg'
  );

-- Bưu điện Trung tâm Sài Gòn | Tọa độ: Wikidata Q2227270
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ho_Chi_Minh_City,_Central_Post_Office,_2020-01_CN-01.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bưu điện Trung tâm Sài Gòn',
       'buu-dien-trung-tam-sai-gon',
       'Phường Sài Gòn, Thành phố Hồ Chí Minh',
       'Bưu điện Trung tâm Sài Gòn là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Sài Gòn, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.7800000,
       106.7000000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'buu-dien-trung-tam-sai-gon'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'buu-dien-trung-tam-sai-gon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/78/Ho_Chi_Minh_City%2C_Central_Post_Office%2C_2020-01_CN-01.jpg',
       'Ho Chi Minh City, Central Post Office, 2020-01 CN-01.jpg. Tác giả: Steffen Schmitz ( more photos ). Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'buu-dien-trung-tam-sai-gon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/78/Ho_Chi_Minh_City%2C_Central_Post_Office%2C_2020-01_CN-01.jpg'
  );

-- Bảo tàng Chứng tích Chiến tranh | Tọa độ: Wikidata Q703871
-- Ảnh: https://commons.wikimedia.org/wiki/File:War_Remnants_Museum.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Chứng tích Chiến tranh',
       'bao-tang-chung-tich-chien-tranh',
       'Phường Xuân Hòa, Thành phố Hồ Chí Minh',
       'Bảo tàng Chứng tích Chiến tranh là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Xuân Hòa, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.7795000,
       106.6920000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-chung-tich-chien-tranh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-chung-tich-chien-tranh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/ca/War_Remnants_Museum.jpg',
       'War Remnants Museum.jpg. Tác giả: Christophe95. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-chung-tich-chien-tranh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/ca/War_Remnants_Museum.jpg'
  );

-- Chợ Bến Thành | Tọa độ: Wikidata Q3232879
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ben_Thanh_market_in_Vietnam_(340932410).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chợ Bến Thành',
       'cho-ben-thanh',
       'Phường Bến Thành, Thành phố Hồ Chí Minh',
       'Chợ Bến Thành là địa điểm tham quan văn hóa và đời sống địa phương tại Phường Bến Thành, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.7725210,
       106.6980190,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cho-ben-thanh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'cho-ben-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/a/a3/Ben_Thanh_market_in_Vietnam_%28340932410%29.jpg',
       'Ben Thanh market in Vietnam (340932410).jpg. Tác giả: MrTMan from Jyväskylä, Finland. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cho-ben-thanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a3/Ben_Thanh_market_in_Vietnam_%28340932410%29.jpg'
  );

-- Địa đạo Củ Chi | Tọa độ: Wikidata Q192721
-- Ảnh: https://commons.wikimedia.org/wiki/File:VietnamCuChiTunnels.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Địa đạo Củ Chi',
       'dia-dao-cu-chi',
       'Xã Nhuận Đức, Thành phố Hồ Chí Minh',
       'Địa đạo Củ Chi là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Nhuận Đức, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.0610000,
       106.5260000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dia-dao-cu-chi'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dia-dao-cu-chi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/68/VietnamCuChiTunnels.jpg',
       'VietnamCuChiTunnels.jpg. Tác giả: Kevyn Jacobs. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'dia-dao-cu-chi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/68/VietnamCuChiTunnels.jpg'
  );

-- Thảo Cầm Viên Sài Gòn | Tọa độ: Wikidata Q3162430
-- Ảnh: https://commons.wikimedia.org/wiki/File:H%E1%BB%93_n%C6%B0%E1%BB%9Bc_%E1%BB%9F_Th%E1%BA%A3o_C%E1%BA%A7m_Vi%C3%AAn.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thảo Cầm Viên Sài Gòn',
       'thao-cam-vien-sai-gon',
       'Phường Sài Gòn, Thành phố Hồ Chí Minh',
       'Thảo Cầm Viên Sài Gòn là địa điểm tham quan, vui chơi và giải trí tại Phường Sài Gòn, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.7880556,
       106.7047222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thao-cam-vien-sai-gon'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('vui-choi', 'check-in')
WHERE d.slug = 'thao-cam-vien-sai-gon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/17/H%E1%BB%93_n%C6%B0%E1%BB%9Bc_%E1%BB%9F_Th%E1%BA%A3o_C%E1%BA%A7m_Vi%C3%AAn.JPG',
       'Hồ nước ở Thảo Cầm Viên.JPG. Tác giả: Hoangvantoanajc. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thao-cam-vien-sai-gon'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/17/H%E1%BB%93_n%C6%B0%E1%BB%9Bc_%E1%BB%9F_Th%E1%BA%A3o_C%E1%BA%A7m_Vi%C3%AAn.JPG'
  );

-- Tượng Chúa Kitô Vua (Vũng Tàu) | Tọa độ: Wikidata Q277837
-- Ảnh: https://commons.wikimedia.org/wiki/File:Statue_of_Jesus_in_Vung_Tau.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tượng Chúa Kitô Vua (Vũng Tàu)',
       'tuong-chua-kito-vua-vung-tau',
       'Phường Vũng Tàu, Thành phố Hồ Chí Minh',
       'Tượng Chúa Kitô Vua (Vũng Tàu) là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Phường Vũng Tàu, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3263900,
       107.0844400,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'tuong-chua-kito-vua-vung-tau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'tuong-chua-kito-vua-vung-tau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/75/Statue_of_Jesus_in_Vung_Tau.jpg',
       'Statue of Jesus in Vung Tau.jpg. Tác giả: Chris Phan from Eugene, Oregon, United States. Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'tuong-chua-kito-vua-vung-tau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/75/Statue_of_Jesus_in_Vung_Tau.jpg'
  );

-- Bãi Sau Vũng Tàu | Tọa độ: Wikidata Q10742297
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%C3%A3i_sau,_V%C5%A9ng_T%C3%A0u,_02_2014.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bãi Sau Vũng Tàu',
       'bai-sau-vung-tau',
       'Phường Vũng Tàu, Thành phố Hồ Chí Minh',
       'Bãi Sau Vũng Tàu là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Phường Vũng Tàu, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3275000,
       107.0880556,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bai-sau-vung-tau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'bai-sau-vung-tau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/ff/B%C3%A3i_sau%2C_V%C5%A9ng_T%C3%A0u%2C_02_2014.JPG',
       'Bãi sau, Vũng Tàu, 02 2014.JPG. Tác giả: Prenn. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bai-sau-vung-tau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/ff/B%C3%A3i_sau%2C_V%C5%A9ng_T%C3%A0u%2C_02_2014.JPG'
  );

-- Nhà tù Côn Đảo | Tọa độ: Wikidata Q2879088
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_t%C3%B9_C%C3%B4n_%C4%90%E1%BA%A3o.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà tù Côn Đảo',
       'nha-tu-con-dao',
       'Đặc khu Côn Đảo, Thành phố Hồ Chí Minh',
       'Nhà tù Côn Đảo là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Đặc khu Côn Đảo, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       8.6889000,
       106.6147995,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tu-con-dao'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tu-con-dao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d5/Nh%C3%A0_t%C3%B9_C%C3%B4n_%C4%90%E1%BA%A3o.JPG',
       'Nhà tù Côn Đảo.JPG. Tác giả: [Tycho] talk , http://shansov.net. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tu-con-dao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d5/Nh%C3%A0_t%C3%B9_C%C3%B4n_%C4%90%E1%BA%A3o.JPG'
  );

-- Chùa Hội Khánh | Tọa độ: Wikidata Q5877747
-- Ảnh: https://commons.wikimedia.org/wiki/File:Buddha_Statue_at_the_H%E1%BB%99i_Kh%C3%A1nh_Temple_in_B%C3%ACnh_D%C6%B0%C6%A1ng,_Vietnam.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Hội Khánh',
       'chua-hoi-khanh',
       'Phường Thủ Dầu Một, Thành phố Hồ Chí Minh',
       'Chùa Hội Khánh là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Thủ Dầu Một, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.9810278,
       106.6596389,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-hoi-khanh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-hoi-khanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/ff/Buddha_Statue_at_the_H%E1%BB%99i_Kh%C3%A1nh_Temple_in_B%C3%ACnh_D%C6%B0%C6%A1ng%2C_Vietnam.jpg',
       'Buddha Statue at the Hội Khánh Temple in Bình Dương, Vietnam.jpg. Tác giả: Gary Cycles. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-hoi-khanh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/ff/Buddha_Statue_at_the_H%E1%BB%99i_Kh%C3%A1nh_Temple_in_B%C3%ACnh_D%C6%B0%C6%A1ng%2C_Vietnam.jpg'
  );

-- Bạch Dinh | Tọa độ: OpenStreetMap way/220753354
-- Ảnh: https://commons.wikimedia.org/wiki/File:White_Palace_Vung_Tau_from_Flycam.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bạch Dinh',
       'bach-dinh',
       'Phường Vũng Tàu, Thành phố Hồ Chí Minh',
       'Bạch Dinh là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Phường Vũng Tàu, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3507372,
       107.0686418,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bach-dinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bach-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/5e/White_Palace_Vung_Tau_from_Flycam.jpg',
       'White Palace Vung Tau from Flycam.jpg. Tác giả: Khanhngujen ( thảo luận ). Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'bach-dinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/5e/White_Palace_Vung_Tau_from_Flycam.jpg'
  );

-- Công viên Văn hóa Đầm Sen | Tọa độ: OpenStreetMap way/32735046
-- Ảnh: https://commons.wikimedia.org/wiki/File:T%C3%A0u_l%E1%BB%99n_v%C3%B2ng_si%C3%AAu_t%E1%BB%91c,_C%C3%B4ng_vi%C3%AAn_%C4%90%E1%BA%A7m_Sen.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Công viên Văn hóa Đầm Sen',
       'cong-vien-van-hoa-dam-sen',
       'Phường Bình Thới, Thành phố Hồ Chí Minh',
       'Công viên Văn hóa Đầm Sen là địa điểm tham quan, vui chơi và giải trí tại Phường Bình Thới, Thành phố Hồ Chí Minh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.7643251,
       106.6387195,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'HCM'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cong-vien-van-hoa-dam-sen'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('vui-choi', 'check-in')
WHERE d.slug = 'cong-vien-van-hoa-dam-sen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/7a/T%C3%A0u_l%E1%BB%99n_v%C3%B2ng_si%C3%AAu_t%E1%BB%91c%2C_C%C3%B4ng_vi%C3%AAn_%C4%90%E1%BA%A7m_Sen.JPG',
       'Tàu lộn vòng siêu tốc, Công viên Đầm Sen.JPG. Tác giả: Prenn. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cong-vien-van-hoa-dam-sen'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7a/T%C3%A0u_l%E1%BB%99n_v%C3%B2ng_si%C3%AAu_t%E1%BB%91c%2C_C%C3%B4ng_vi%C3%AAn_%C4%90%E1%BA%A7m_Sen.JPG'
  );

-- ===== TNI | Tỉnh Tây Ninh | 6 địa điểm =====

-- Tòa Thánh Tây Ninh | Tọa độ: Wikidata Q10831162
-- Ảnh: https://commons.wikimedia.org/wiki/File:T%C3%B2a_Th%C3%A1nh_T%C3%A2y_Ninh_1214.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tòa Thánh Tây Ninh',
       'toa-thanh-tay-ninh',
       'Phường Long Hoa, Tỉnh Tây Ninh',
       'Tòa Thánh Tây Ninh là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Long Hoa, Tỉnh Tây Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.3038580,
       106.1335250,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'toa-thanh-tay-ninh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'toa-thanh-tay-ninh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3b/T%C3%B2a_Th%C3%A1nh_T%C3%A2y_Ninh_1214.JPG',
       'Tòa Thánh Tây Ninh 1214.JPG. Tác giả: Anthony Leekien. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'toa-thanh-tay-ninh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3b/T%C3%B2a_Th%C3%A1nh_T%C3%A2y_Ninh_1214.JPG'
  );

-- Chùa Gò Kén | Tọa độ: Wikidata Q32251914
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BB%95ng_ch%C3%B9a_G%C3%B2_K%C3%A9n_T%C3%A2y_Ninh,_2022.png | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Gò Kén',
       'chua-go-ken',
       'Phường Hòa Thành, Tỉnh Tây Ninh',
       'Chùa Gò Kén là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hòa Thành, Tỉnh Tây Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.2742284,
       106.1042040,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-go-ken'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-go-ken'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e9/C%E1%BB%95ng_ch%C3%B9a_G%C3%B2_K%C3%A9n_T%C3%A2y_Ninh%2C_2022.png',
       'Cổng chùa Gò Kén Tây Ninh, 2022.png. Tác giả: Khangdora2809. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-go-ken'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e9/C%E1%BB%95ng_ch%C3%B9a_G%C3%B2_K%C3%A9n_T%C3%A2y_Ninh%2C_2022.png'
  );

-- Căn cứ Trung ương Cục miền Nam | Tọa độ: OpenStreetMap node/2905672920
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nguyenvanlinh-twcucmiennam.png | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Căn cứ Trung ương Cục miền Nam',
       'can-cu-trung-uong-cuc-mien-nam',
       'Xã Tân Lập, Tỉnh Tây Ninh',
       'Căn cứ Trung ương Cục miền Nam là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Tân Lập, Tỉnh Tây Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.7329945,
       106.0767654,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'can-cu-trung-uong-cuc-mien-nam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'can-cu-trung-uong-cuc-mien-nam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6c/Nguyenvanlinh-twcucmiennam.png',
       'Nguyenvanlinh-twcucmiennam.png. Tác giả: Sài Gòn Ăn Chơi 24h. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'can-cu-trung-uong-cuc-mien-nam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6c/Nguyenvanlinh-twcucmiennam.png'
  );

-- Tượng Phật Bà Tây Bổ Đà Sơn | Tọa độ: OpenStreetMap way/1162900360
-- Ảnh: https://commons.wikimedia.org/wiki/File:T%C6%B0%E1%BB%A3ng_Ph%E1%BA%ADt_B%C3%A0_T%C3%A2y_B%E1%BB%95_%C4%90%C3%A0_S%C6%A1n,_T%C3%A2y_Ninh.png | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tượng Phật Bà Tây Bổ Đà Sơn',
       'tuong-phat-ba-tay-bo-da-son',
       'Phường Bình Minh, Tỉnh Tây Ninh',
       'Tượng Phật Bà Tây Bổ Đà Sơn là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Phường Bình Minh, Tỉnh Tây Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.3825442,
       106.1711783,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'tuong-phat-ba-tay-bo-da-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'tuong-phat-ba-tay-bo-da-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/89/T%C6%B0%E1%BB%A3ng_Ph%E1%BA%ADt_B%C3%A0_T%C3%A2y_B%E1%BB%95_%C4%90%C3%A0_S%C6%A1n%2C_T%C3%A2y_Ninh.png',
       'Tượng Phật Bà Tây Bổ Đà Sơn, Tây Ninh.png. Tác giả: Khangdora2809. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'tuong-phat-ba-tay-bo-da-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/89/T%C6%B0%E1%BB%A3ng_Ph%E1%BA%ADt_B%C3%A0_T%C3%A2y_B%E1%BB%95_%C4%90%C3%A0_S%C6%A1n%2C_T%C3%A2y_Ninh.png'
  );

-- Khu du lịch Núi Bà Đen | Tọa độ: OpenStreetMap way/1162904824
-- Ảnh: https://commons.wikimedia.org/wiki/File:Aerial_tram_in_Black_Virgin_Mountain.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu du lịch Núi Bà Đen',
       'khu-du-lich-nui-ba-den',
       'Phường Bình Minh, Tỉnh Tây Ninh',
       'Khu du lịch Núi Bà Đen là địa điểm tham quan, vui chơi và giải trí tại Phường Bình Minh, Tỉnh Tây Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       11.3825412,
       106.1722976,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-du-lich-nui-ba-den'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('vui-choi', 'check-in')
WHERE d.slug = 'khu-du-lich-nui-ba-den'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/df/Aerial_tram_in_Black_Virgin_Mountain.jpg',
       'Aerial tram in Black Virgin Mountain.jpg. Tác giả: Baoothersks. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-du-lich-nui-ba-den'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/df/Aerial_tram_in_Black_Virgin_Mountain.jpg'
  );

-- Khu di tích lịch sử Vàm Nhựt Tảo | Tọa độ: OpenStreetMap way/1181428811
-- Ảnh: https://commons.wikimedia.org/wiki/File:V%C3%A0m_Nh%E1%BB%B1t_T%E1%BA%A3o.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu di tích lịch sử Vàm Nhựt Tảo',
       'khu-di-tich-lich-su-vam-nhut-tao',
       'Xã Nhựt Tảo, Tỉnh Tây Ninh',
       'Khu di tích lịch sử Vàm Nhựt Tảo là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Nhựt Tảo, Tỉnh Tây Ninh. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.5611303,
       106.5175639,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'TNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-di-tich-lich-su-vam-nhut-tao'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-di-tich-lich-su-vam-nhut-tao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b2/V%C3%A0m_Nh%E1%BB%B1t_T%E1%BA%A3o.jpg',
       'Vàm Nhựt Tảo.jpg. Tác giả: Tantq1029. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-di-tich-lich-su-vam-nhut-tao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b2/V%C3%A0m_Nh%E1%BB%B1t_T%E1%BA%A3o.jpg'
  );

-- ===== DTP | Tỉnh Đồng Tháp | 10 địa điểm =====

-- Vườn quốc gia Tràm Chim | Tọa độ: Wikidata Q586985
-- Ảnh: https://commons.wikimedia.org/wiki/File:%C4%90%E1%BB%93ng_c%E1%BB%8F_v%C3%A0_chim_n%C6%B0%E1%BB%9Bc.jpg | Giấy phép: http://creativecommons.org/licenses/by-sa/3.0/
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia Tràm Chim',
       'vuon-quoc-gia-tram-chim',
       'Xã Tam Nông, Tỉnh Đồng Tháp',
       'Vườn quốc gia Tràm Chim là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Tam Nông, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.7250000,
       105.5170000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-tram-chim'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-tram-chim'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/fa/%C4%90%E1%BB%93ng_c%E1%BB%8F_v%C3%A0_chim_n%C6%B0%E1%BB%9Bc.jpg',
       'Đồng cỏ và chim nước.jpg. Tác giả: Quoilp at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-tram-chim'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/fa/%C4%90%E1%BB%93ng_c%E1%BB%8F_v%C3%A0_chim_n%C6%B0%E1%BB%9Bc.jpg'
  );

-- Khu di tích Gò Tháp | Tọa độ: Wikidata Q10763514
-- Ảnh: https://commons.wikimedia.org/wiki/File:Cong_vao_khu_di_tich_go_thap.xa_My_hoa,_huyen_Th%C3%A1p_M%C6%B0%E1%BB%9Di,_%C4%90%E1%BB%93ng_Th%C3%A1p,_Vi%E1%BB%87t_Nam_-_panoramio.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu di tích Gò Tháp',
       'khu-di-tich-go-thap',
       'Xã Đốc Binh Kiều, Tỉnh Đồng Tháp',
       'Khu di tích Gò Tháp là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Đốc Binh Kiều, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.5974190,
       105.8249480,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-di-tich-go-thap'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-di-tich-go-thap'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1b/Cong_vao_khu_di_tich_go_thap.xa_My_hoa%2C_huyen_Th%C3%A1p_M%C6%B0%E1%BB%9Di%2C_%C4%90%E1%BB%93ng_Th%C3%A1p%2C_Vi%E1%BB%87t_Nam_-_panoramio.jpg',
       'Cong vao khu di tich go thap.xa My hoa, huyen Tháp Mười, Đồng Tháp, Việt Nam - panoramio.jpg. Tác giả: trungydang. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-di-tich-go-thap'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Cong_vao_khu_di_tich_go_thap.xa_My_hoa%2C_huyen_Th%C3%A1p_M%C6%B0%E1%BB%9Di%2C_%C4%90%E1%BB%93ng_Th%C3%A1p%2C_Vi%E1%BB%87t_Nam_-_panoramio.jpg'
  );

-- Chùa Vĩnh Tràng | Tọa độ: Wikidata Q7932540
-- Ảnh: https://commons.wikimedia.org/wiki/File:Budai.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Vĩnh Tràng',
       'chua-vinh-trang',
       'Phường Mỹ Phong, Tỉnh Đồng Tháp',
       'Chùa Vĩnh Tràng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Mỹ Phong, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3628090,
       106.3737490,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-vinh-trang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-vinh-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/83/Budai.jpg',
       'Budai.jpg. Tác giả: Milei.vencel , Hungary. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-vinh-trang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/83/Budai.jpg'
  );

-- Cù lao Thới Sơn | Tọa độ: Wikidata Q16480765
-- Ảnh: https://commons.wikimedia.org/wiki/File:T%C3%A0u_du_l%E1%BB%8Bch_gh%C3%A9_c%E1%BB%93n_L%C3%A2n.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cù lao Thới Sơn',
       'cu-lao-thoi-son',
       'Phường Thới Sơn, Tỉnh Đồng Tháp',
       'Cù lao Thới Sơn là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Phường Thới Sơn, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3323611,
       106.3301389,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cu-lao-thoi-son'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'cu-lao-thoi-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/43/T%C3%A0u_du_l%E1%BB%8Bch_gh%C3%A9_c%E1%BB%93n_L%C3%A2n.jpg',
       'Tàu du lịch ghé cồn Lân.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cu-lao-thoi-son'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/43/T%C3%A0u_du_l%E1%BB%8Bch_gh%C3%A9_c%E1%BB%93n_L%C3%A2n.jpg'
  );

-- Nhà thờ chính tòa Mỹ Tho | Tọa độ: Wikidata Q18460004
-- Ảnh: https://commons.wikimedia.org/wiki/File:Cathedral_My_Tho.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Mỹ Tho',
       'nha-tho-chinh-toa-my-tho',
       'Phường Mỹ Tho, Tỉnh Đồng Tháp',
       'Nhà thờ chính tòa Mỹ Tho là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Mỹ Tho, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3614397,
       106.3649257,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-my-tho'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-my-tho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c3/Cathedral_My_Tho.jpg',
       'Cathedral My Tho.jpg. Tác giả: Hoangvantoanajc. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-my-tho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c3/Cathedral_My_Tho.jpg'
  );

-- Khu di tích Nguyễn Sinh Sắc | Tọa độ: OpenStreetMap way/1244769154
-- Ảnh: https://commons.wikimedia.org/wiki/File:M%E1%BB%99_Nguy%E1%BB%85n_Sinh_S%E1%BA%AFc_%E1%BB%9F_Cao_L%C3%A3nh.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu di tích Nguyễn Sinh Sắc',
       'khu-di-tich-nguyen-sinh-sac',
       'Phường Cao Lãnh, Tỉnh Đồng Tháp',
       'Khu di tích Nguyễn Sinh Sắc là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Cao Lãnh, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.4483024,
       105.6319195,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-di-tich-nguyen-sinh-sac'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'khu-di-tich-nguyen-sinh-sac'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e8/M%E1%BB%99_Nguy%E1%BB%85n_Sinh_S%E1%BA%AFc_%E1%BB%9F_Cao_L%C3%A3nh.jpg',
       'Mộ Nguyễn Sinh Sắc ở Cao Lãnh.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-di-tich-nguyen-sinh-sac'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e8/M%E1%BB%99_Nguy%E1%BB%85n_Sinh_S%E1%BA%AFc_%E1%BB%9F_Cao_L%C3%A3nh.jpg'
  );

-- Chùa Hội Phước | Tọa độ: Wikidata Q65174837
-- Ảnh: https://commons.wikimedia.org/wiki/File:Hoi_Phuoc_Temple.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Hội Phước',
       'chua-hoi-phuoc',
       'Xã Lai Vung, Tỉnh Đồng Tháp',
       'Chùa Hội Phước là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Lai Vung, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.2592000,
       105.5854000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-hoi-phuoc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-hoi-phuoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/9/91/Hoi_Phuoc_Temple.jpg',
       'Hoi Phuoc Temple.jpg. Tác giả: Duong Dang Khoi. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-hoi-phuoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/9/91/Hoi_Phuoc_Temple.jpg'
  );

-- Nhà thờ Cái Bè | Tọa độ: Wikidata Q140723649
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_C%C3%A1i_B%C3%A8.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Cái Bè',
       'nha-tho-cai-be',
       'Xã Cái Bè, Tỉnh Đồng Tháp',
       'Nhà thờ Cái Bè là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Cái Bè, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3379093,
       106.0353446,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-cai-be'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-cai-be'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/64/Nh%C3%A0_th%E1%BB%9D_C%C3%A1i_B%C3%A8.jpg',
       'Nhà thờ Cái Bè.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-cai-be'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/64/Nh%C3%A0_th%E1%BB%9D_C%C3%A1i_B%C3%A8.jpg'
  );

-- Nhà cổ Huỳnh Thủy Lê | Tọa độ: OpenStreetMap node/5227610721
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_c%E1%BB%95_Hu%E1%BB%B3nh_Th%E1%BB%A7y_L%C3%AA.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà cổ Huỳnh Thủy Lê',
       'nha-co-huynh-thuy-le',
       'Phường Sa Đéc, Tỉnh Đồng Tháp',
       'Nhà cổ Huỳnh Thủy Lê là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Sa Đéc, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.2939176,
       105.7682978,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-co-huynh-thuy-le'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-co-huynh-thuy-le'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/b3/Nh%C3%A0_c%E1%BB%95_Hu%E1%BB%B3nh_Th%E1%BB%A7y_L%C3%AA.jpg',
       'Nhà cổ Huỳnh Thủy Lê.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-co-huynh-thuy-le'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/b3/Nh%C3%A0_c%E1%BB%95_Hu%E1%BB%B3nh_Th%E1%BB%A7y_L%C3%AA.jpg'
  );

-- Trại rắn Đồng Tâm | Tọa độ: OpenStreetMap way/463574874
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tr%E1%BA%A1i_r%E1%BA%AFn_%C4%90%E1%BB%93ng_T%C3%A2m.JPG | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Trại rắn Đồng Tâm',
       'trai-ran-dong-tam',
       'Xã Kim Sơn, Tỉnh Đồng Tháp',
       'Trại rắn Đồng Tâm là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Xã Kim Sơn, Tỉnh Đồng Tháp. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3509057,
       106.2963739,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'DTP'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'trai-ran-dong-tam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('vui-choi', 'check-in')
WHERE d.slug = 'trai-ran-dong-tam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e4/Tr%E1%BA%A1i_r%E1%BA%AFn_%C4%90%E1%BB%93ng_T%C3%A2m.JPG',
       'Trại rắn Đồng Tâm.JPG. Tác giả: Hoangvantoanajc. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'trai-ran-dong-tam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e4/Tr%E1%BA%A1i_r%E1%BA%AFn_%C4%90%E1%BB%93ng_T%C3%A2m.JPG'
  );

-- ===== VLO | Tỉnh Vĩnh Long | 8 địa điểm =====

-- Nhà thờ Đồng Phú | Tọa độ: OpenStreetMap node/11493075069
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_Th%E1%BB%9D_%C4%90%E1%BB%93ng_Ph%C3%BA.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Đồng Phú',
       'nha-tho-dong-phu',
       'Xã An Bình, Tỉnh Vĩnh Long',
       'Nhà thờ Đồng Phú là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã An Bình, Tỉnh Vĩnh Long. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3079017,
       105.9970069,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'VLO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-dong-phu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'nha-tho-dong-phu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/cf/Nh%C3%A0_Th%E1%BB%9D_%C4%90%E1%BB%93ng_Ph%C3%BA.jpg',
       'Nhà Thờ Đồng Phú.jpg. Tác giả: ZuckPham. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-dong-phu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/cf/Nh%C3%A0_Th%E1%BB%9D_%C4%90%E1%BB%93ng_Ph%C3%BA.jpg'
  );

-- Lăng Nguyễn Đình Chiểu | Tọa độ: Wikidata Q32178090
-- Ảnh: https://commons.wikimedia.org/wiki/File:L%C4%83ng_Nguy%E1%BB%85n_%C4%90%C3%ACnh_Chi%E1%BB%83u.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Lăng Nguyễn Đình Chiểu',
       'lang-nguyen-dinh-chieu',
       'Xã Ba Tri, Tỉnh Vĩnh Long',
       'Lăng Nguyễn Đình Chiểu là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Ba Tri, Tỉnh Vĩnh Long. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0370830,
       106.5823050,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'VLO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'lang-nguyen-dinh-chieu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'lang-nguyen-dinh-chieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f5/L%C4%83ng_Nguy%E1%BB%85n_%C4%90%C3%ACnh_Chi%E1%BB%83u.jpg',
       'Lăng Nguyễn Đình Chiểu.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'lang-nguyen-dinh-chieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f5/L%C4%83ng_Nguy%E1%BB%85n_%C4%90%C3%ACnh_Chi%E1%BB%83u.jpg'
  );

-- Cồn Phụng | Tọa độ: Wikidata Q10752630
-- Ảnh: https://commons.wikimedia.org/wiki/File:T%C3%A0u_du_l%E1%BB%8Bch_c%E1%BA%B7p_b%E1%BA%BFn_c%E1%BB%93n_Ph%E1%BB%A5ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Cồn Phụng',
       'con-phung',
       'Xã Phú Túc, Tỉnh Vĩnh Long',
       'Cồn Phụng là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Xã Phú Túc, Tỉnh Vĩnh Long. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.3333056,
       106.3565000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'VLO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'con-phung'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'con-phung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3c/T%C3%A0u_du_l%E1%BB%8Bch_c%E1%BA%B7p_b%E1%BA%BFn_c%E1%BB%93n_Ph%E1%BB%A5ng.jpg',
       'Tàu du lịch cặp bến cồn Phụng.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'con-phung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3c/T%C3%A0u_du_l%E1%BB%8Bch_c%E1%BA%B7p_b%E1%BA%BFn_c%E1%BB%93n_Ph%E1%BB%A5ng.jpg'
  );

-- Nhà thờ chính tòa Vĩnh Long | Tọa độ: Wikidata Q25418303
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_t%C3%B2a_V%C4%A9nh_Long.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ chính tòa Vĩnh Long',
       'nha-tho-chinh-toa-vinh-long',
       'Phường Long Châu, Tỉnh Vĩnh Long',
       'Nhà thờ chính tòa Vĩnh Long là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Long Châu, Tỉnh Vĩnh Long. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.2531700,
       105.9640100,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'VLO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-chinh-toa-vinh-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-chinh-toa-vinh-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/56/Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_t%C3%B2a_V%C4%A9nh_Long.jpg',
       'Nhà thờ chính tòa Vĩnh Long.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-chinh-toa-vinh-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/56/Nh%C3%A0_th%E1%BB%9D_ch%C3%ADnh_t%C3%B2a_V%C4%A9nh_Long.jpg'
  );

-- Chùa Âng | Tọa độ: OpenStreetMap way/288574348
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_%C3%82ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Âng',
       'chua-ang',
       'Phường Nguyệt Hóa, Tỉnh Vĩnh Long',
       'Chùa Âng là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Nguyệt Hóa, Tỉnh Vĩnh Long. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.9159554,
       106.3034636,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'VLO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-ang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-ang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0e/Ch%C3%B9a_%C3%82ng.jpg',
       'Chùa Âng.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-ang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0e/Ch%C3%B9a_%C3%82ng.jpg'
  );

-- Ao Bà Om | Tọa độ: OpenStreetMap way/76041615
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ao_B%C3%A0_Om,_Tr%C3%A0_Vinh.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Ao Bà Om',
       'ao-ba-om',
       'Phường Nguyệt Hóa, Tỉnh Vĩnh Long',
       'Ao Bà Om là địa điểm cảnh quan mặt nước và tham quan thiên nhiên tại Phường Nguyệt Hóa, Tỉnh Vĩnh Long. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.9176672,
       106.3040314,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'VLO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ao-ba-om'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'ao-ba-om'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/18/Ao_B%C3%A0_Om%2C_Tr%C3%A0_Vinh.jpg',
       'Ao Bà Om, Trà Vinh.jpg. Tác giả: ASM at Vietnamese Wikipedia. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ao-ba-om'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/18/Ao_B%C3%A0_Om%2C_Tr%C3%A0_Vinh.jpg'
  );

-- Chùa Hang (Trà Vinh) | Tọa độ: OpenStreetMap way/288582896
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BB%95ng_ch%C3%B9a_Hang_(Tr%C3%A0_Vinh).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Hang (Trà Vinh)',
       'chua-hang-tra-vinh',
       'Xã Châu Thành, Tỉnh Vĩnh Long',
       'Chùa Hang (Trà Vinh) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Châu Thành, Tỉnh Vĩnh Long. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.8876523,
       106.3451200,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'VLO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-hang-tra-vinh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-hang-tra-vinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/01/C%E1%BB%95ng_ch%C3%B9a_Hang_%28Tr%C3%A0_Vinh%29.jpg',
       'Cổng chùa Hang (Trà Vinh).jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-hang-tra-vinh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/01/C%E1%BB%95ng_ch%C3%B9a_Hang_%28Tr%C3%A0_Vinh%29.jpg'
  );

-- Văn Thánh Miếu Vĩnh Long | Tọa độ: OpenStreetMap way/702380379
-- Ảnh: https://commons.wikimedia.org/wiki/File:V%C4%83n_Th%C3%A1nh_Mi%E1%BA%BFu_V%C4%A9nh_Long.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Văn Thánh Miếu Vĩnh Long',
       'van-thanh-mieu-vinh-long',
       'Phường Phước Hậu, Tỉnh Vĩnh Long',
       'Văn Thánh Miếu Vĩnh Long là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Phước Hậu, Tỉnh Vĩnh Long. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.2428918,
       105.9846095,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'VLO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'van-thanh-mieu-vinh-long'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'van-thanh-mieu-vinh-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/60/V%C4%83n_Th%C3%A1nh_Mi%E1%BA%BFu_V%C4%A9nh_Long.jpg',
       'Văn Thánh Miếu Vĩnh Long.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'van-thanh-mieu-vinh-long'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/60/V%C4%83n_Th%C3%A1nh_Mi%E1%BA%BFu_V%C4%A9nh_Long.jpg'
  );

-- ===== AGI | Tỉnh An Giang | 12 địa điểm =====

-- Núi Sam | Tọa độ: Wikidata Q10802044
-- Ảnh: https://commons.wikimedia.org/wiki/File:Le_Mont_Sam_(Vietnam)_(6589335173).jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Núi Sam',
       'nui-sam',
       'Phường Vĩnh Tế, Tỉnh An Giang',
       'Núi Sam là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Phường Vĩnh Tế, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.6766667,
       105.0775000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nui-sam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'nui-sam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/b/bb/Le_Mont_Sam_%28Vietnam%29_%286589335173%29.jpg',
       'Le Mont Sam (Vietnam) (6589335173).jpg. Tác giả: Jean-Pierre Dalbéra from Paris, France. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nui-sam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/b/bb/Le_Mont_Sam_%28Vietnam%29_%286589335173%29.jpg'
  );

-- Núi Cấm | Tọa độ: Wikidata Q2271065
-- Ảnh: https://commons.wikimedia.org/wiki/File:N%C3%BAi_C%E1%BA%A5m.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Núi Cấm',
       'nui-cam',
       'Xã Núi Cấm, Tỉnh An Giang',
       'Núi Cấm là địa điểm cảnh quan đồi núi và tham quan thiên nhiên tại Xã Núi Cấm, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.4830556,
       105.0152778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nui-cam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'nui-cam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c0/N%C3%BAi_C%E1%BA%A5m.jpg',
       'Núi Cấm.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nui-cam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c0/N%C3%BAi_C%E1%BA%A5m.jpg'
  );

-- Rừng tràm Trà Sư | Tọa độ: Wikidata Q16480259
-- Ảnh: https://commons.wikimedia.org/wiki/File:R%E1%BB%ABng_tr%C3%A0m_Tr%C3%A0_S%C6%B0.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Rừng tràm Trà Sư',
       'rung-tram-tra-su',
       'Xã An Cư, Tỉnh An Giang',
       'Rừng tràm Trà Sư là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã An Cư, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.5855560,
       105.0586110,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'rung-tram-tra-su'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'rung-tram-tra-su'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/f/f3/R%E1%BB%ABng_tr%C3%A0m_Tr%C3%A0_S%C6%B0.jpg',
       'Rừng tràm Trà Sư.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'rung-tram-tra-su'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/f/f3/R%E1%BB%ABng_tr%C3%A0m_Tr%C3%A0_S%C6%B0.jpg'
  );

-- Bãi Sao | Tọa độ: Wikidata Q32199900
-- Ảnh: https://commons.wikimedia.org/wiki/File:Bai-sao-phu-quoc-tuonglamphotos.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bãi Sao',
       'bai-sao',
       'Đặc khu Phú Quốc, Tỉnh An Giang',
       'Bãi Sao là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Đặc khu Phú Quốc, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0572980,
       104.0363920,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bai-sao'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'bai-sao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6e/Bai-sao-phu-quoc-tuonglamphotos.jpg',
       'Bai-sao-phu-quoc-tuonglamphotos.jpg. Tác giả: [//commons.wikimedia.org/wiki/User:Trantuonglam Trantuonglam]. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'bai-sao'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Bai-sao-phu-quoc-tuonglamphotos.jpg'
  );

-- Dinh Cậu | Tọa độ: Wikidata Q10755585
-- Ảnh: https://commons.wikimedia.org/wiki/File:Dinh_C%E1%BA%ADu_%E1%BB%9F_Ph%C3%BA_Qu%E1%BB%91c.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Dinh Cậu',
       'dinh-cau',
       'Đặc khu Phú Quốc, Tỉnh An Giang',
       'Dinh Cậu là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Đặc khu Phú Quốc, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.2172390,
       103.9564140,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-cau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dinh-cau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/c/c3/Dinh_C%E1%BA%ADu_%E1%BB%9F_Ph%C3%BA_Qu%E1%BB%91c.jpg',
       'Dinh Cậu ở Phú Quốc.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-cau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c3/Dinh_C%E1%BA%ADu_%E1%BB%9F_Ph%C3%BA_Qu%E1%BB%91c.jpg'
  );

-- Nhà tù Phú Quốc | Tọa độ: Wikidata Q10800918
-- Ảnh: https://commons.wikimedia.org/wiki/File:Gef%C3%A4ngnisanlage_auf_Phu_Quoc_%22Coconut_Tree_Prison%22.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà tù Phú Quốc',
       'nha-tu-phu-quoc',
       'Đặc khu Phú Quốc, Tỉnh An Giang',
       'Nhà tù Phú Quốc là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Đặc khu Phú Quốc, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0443330,
       104.0178330,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tu-phu-quoc'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tu-phu-quoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e3/Gef%C3%A4ngnisanlage_auf_Phu_Quoc_%22Coconut_Tree_Prison%22.jpg',
       'Gefängnisanlage auf Phu Quoc "Coconut Tree Prison".jpg. Tác giả: RolfBerndArnold. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tu-phu-quoc'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e3/Gef%C3%A4ngnisanlage_auf_Phu_Quoc_%22Coconut_Tree_Prison%22.jpg'
  );

-- Quần đảo Nam Du | Tọa độ: Wikidata Q10797040
-- Ảnh: https://commons.wikimedia.org/wiki/File:Cau_cang_Dao_cu_tron-quan_Dao_nam_du._xa_An_S%C6%A1n,_Huyen_Ki%C3%AAn_H%E1%BA%A3i,_t%E1%BB%89nh_Ki%C3%AAn_Giang,_Vi%E1%BB%87t_Nam,02-07-16-Dyt_-_panoramio.jpg | Giấy phép: https://creativecommons.org/licenses/by/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Quần đảo Nam Du',
       'quan-dao-nam-du',
       'Đặc khu Kiên Hải, Tỉnh An Giang',
       'Quần đảo Nam Du là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Đặc khu Kiên Hải, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.6855556,
       104.3463889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'quan-dao-nam-du'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'quan-dao-nam-du'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/ef/Cau_cang_Dao_cu_tron-quan_Dao_nam_du._xa_An_S%C6%A1n%2C_Huyen_Ki%C3%AAn_H%E1%BA%A3i%2C_t%E1%BB%89nh_Ki%C3%AAn_Giang%2C_Vi%E1%BB%87t_Nam%2C02-07-16-Dyt_-_panoramio.jpg',
       'Cau cang Dao cu tron-quan Dao nam du. xa An Sơn, Huyen Kiên Hải, tỉnh Kiên Giang, Việt Nam,02-07-16-Dyt - panoramio.jpg. Tác giả: trungydang. Giấy phép: CC BY 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'quan-dao-nam-du'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/ef/Cau_cang_Dao_cu_tron-quan_Dao_nam_du._xa_An_S%C6%A1n%2C_Huyen_Ki%C3%AAn_H%E1%BA%A3i%2C_t%E1%BB%89nh_Ki%C3%AAn_Giang%2C_Vi%E1%BB%87t_Nam%2C02-07-16-Dyt_-_panoramio.jpg'
  );

-- Chùa Tam Bảo (Rạch Giá) | Tọa độ: Wikidata Q10748538
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_S%E1%BA%AFc_T%E1%BB%A9_Tam_B%E1%BA%A3o_RG.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Tam Bảo (Rạch Giá)',
       'chua-tam-bao-rach-gia',
       'Phường Rạch Giá, Tỉnh An Giang',
       'Chùa Tam Bảo (Rạch Giá) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Rạch Giá, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0077778,
       105.0841667,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-tam-bao-rach-gia'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-tam-bao-rach-gia'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/db/Ch%C3%B9a_S%E1%BA%AFc_T%E1%BB%A9_Tam_B%E1%BA%A3o_RG.jpg',
       'Chùa Sắc Tứ Tam Bảo RG.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-tam-bao-rach-gia'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/db/Ch%C3%B9a_S%E1%BA%AFc_T%E1%BB%A9_Tam_B%E1%BA%A3o_RG.jpg'
  );

-- Vườn quốc gia U Minh Thượng | Tọa độ: Wikidata Q1536917
-- Ảnh: https://commons.wikimedia.org/wiki/File:RungUMinh1.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia U Minh Thượng',
       'vuon-quoc-gia-u-minh-thuong',
       'Xã U Minh Thượng, Tỉnh An Giang',
       'Vườn quốc gia U Minh Thượng là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã U Minh Thượng, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.5833300,
       105.0830000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-u-minh-thuong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-u-minh-thuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/5e/RungUMinh1.jpg',
       'RungUMinh1.jpg. Tác giả: Mongnt. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-u-minh-thuong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/5e/RungUMinh1.jpg'
  );

-- Lăng Thoại Ngọc Hầu | Tọa độ: OpenStreetMap node/1814474846
-- Ảnh: https://commons.wikimedia.org/wiki/File:Tr%C6%B0%E1%BB%9Bc_l%C4%83ng_Th%E1%BA%A1i_Ng%E1%BB%8Dc_H%E1%BA%A7u.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Lăng Thoại Ngọc Hầu',
       'lang-thoai-ngoc-hau',
       'Phường Vĩnh Tế, Tỉnh An Giang',
       'Lăng Thoại Ngọc Hầu là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Vĩnh Tế, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.6817684,
       105.0788583,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'lang-thoai-ngoc-hau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'lang-thoai-ngoc-hau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/4/41/Tr%C6%B0%E1%BB%9Bc_l%C4%83ng_Th%E1%BA%A1i_Ng%E1%BB%8Dc_H%E1%BA%A7u.jpg',
       'Trước lăng Thại Ngọc Hầu.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'lang-thoai-ngoc-hau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/4/41/Tr%C6%B0%E1%BB%9Bc_l%C4%83ng_Th%E1%BA%A1i_Ng%E1%BB%8Dc_H%E1%BA%A7u.jpg'
  );

-- Chùa Tây An | Tọa độ: OpenStreetMap node/1814474832
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_T%C3%A2y_An_n%C3%BAi_Sam.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Tây An',
       'chua-tay-an',
       'Phường Vĩnh Tế, Tỉnh An Giang',
       'Chùa Tây An là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Vĩnh Tế, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.6813414,
       105.0809718,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-tay-an'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-tay-an'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/56/Ch%C3%B9a_T%C3%A2y_An_n%C3%BAi_Sam.jpg',
       'Chùa Tây An núi Sam.jpg. Tác giả: Thuydaonguyen. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-tay-an'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/56/Ch%C3%B9a_T%C3%A2y_An_n%C3%BAi_Sam.jpg'
  );

-- Suối Tranh | Tọa độ: OpenStreetMap node/357411250
-- Ảnh: https://commons.wikimedia.org/wiki/File:Th%C3%A1c_Su%E1%BB%91i_Tranh.jpg | Giấy phép: https://creativecommons.org/licenses/by/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Suối Tranh',
       'suoi-tranh',
       'Đặc khu Phú Quốc, Tỉnh An Giang',
       'Suối Tranh là địa điểm tham quan cảnh quan tự nhiên tại Đặc khu Phú Quốc, Tỉnh An Giang. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.1837812,
       104.0153429,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'AGI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'suoi-tranh'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'suoi-tranh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/d4/Th%C3%A1c_Su%E1%BB%91i_Tranh.jpg',
       'Thác Suối Tranh.jpg. Tác giả: Stefan from Dresden, Germany. Giấy phép: CC BY 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'suoi-tranh'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/d4/Th%C3%A1c_Su%E1%BB%91i_Tranh.jpg'
  );

-- ===== CTO | Thành phố Cần Thơ | 12 địa điểm =====

-- Chợ nổi Cái Răng | Tọa độ: Wikidata Q10748803
-- Ảnh: https://commons.wikimedia.org/wiki/File:M%E1%BB%99t_c%E1%BA%A3nh_%E1%BB%9F_ch%E1%BB%A3_n%E1%BB%95i_C%C3%A1i_R%C4%83ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chợ nổi Cái Răng',
       'cho-noi-cai-rang',
       'Thành phố Cần Thơ',
       'Chợ nổi Cái Răng là địa điểm tham quan văn hóa và đời sống địa phương tại Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0050000,
       105.7460000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'cho-noi-cai-rang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'cho-noi-cai-rang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/62/M%E1%BB%99t_c%E1%BA%A3nh_%E1%BB%9F_ch%E1%BB%A3_n%E1%BB%95i_C%C3%A1i_R%C4%83ng.jpg',
       'Một cảnh ở chợ nổi Cái Răng.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'cho-noi-cai-rang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/62/M%E1%BB%99t_c%E1%BA%A3nh_%E1%BB%9F_ch%E1%BB%A3_n%E1%BB%95i_C%C3%A1i_R%C4%83ng.jpg'
  );

-- Đình Bình Thủy | Tọa độ: Wikidata Q10840570
-- Ảnh: https://commons.wikimedia.org/wiki/File:Long_Tuy%E1%BB%81n_C%E1%BB%95_Mi%E1%BA%BFu.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Đình Bình Thủy',
       'dinh-binh-thuy',
       'Phường Bình Thủy, Thành phố Cần Thơ',
       'Đình Bình Thủy là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Bình Thủy, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0722529,
       105.7525214,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'dinh-binh-thuy'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'dinh-binh-thuy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/da/Long_Tuy%E1%BB%81n_C%E1%BB%95_Mi%E1%BA%BFu.jpg',
       'Long Tuyền Cổ Miếu.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'dinh-binh-thuy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/da/Long_Tuy%E1%BB%81n_C%E1%BB%95_Mi%E1%BA%BFu.jpg'
  );

-- Bảo tàng Cần Thơ | Tọa độ: Wikidata Q5029086
-- Ảnh: https://commons.wikimedia.org/wiki/File:Can_Tho_Museum.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bảo tàng Cần Thơ',
       'bao-tang-can-tho',
       'Phường Ninh Kiều, Thành phố Cần Thơ',
       'Bảo tàng Cần Thơ là không gian trưng bày và điểm tham quan văn hóa, giáo dục tại Phường Ninh Kiều, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0352000,
       105.7867000,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'bao-tang-can-tho'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'bao-tang-can-tho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/d/da/Can_Tho_Museum.jpg',
       'Can Tho Museum.jpg. Tác giả: Daaé. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'bao-tang-can-tho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/d/da/Can_Tho_Museum.jpg'
  );

-- Chùa Dơi | Tọa độ: Wikidata Q10748406
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_D%C6%A1i_(45715215502).jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/2.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Dơi',
       'chua-doi',
       'Phường Phú Lợi, Thành phố Cần Thơ',
       'Chùa Dơi là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Phú Lợi, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.5789400,
       105.9722044,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-doi'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-doi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/54/Ch%C3%B9a_D%C6%A1i_%2845715215502%29.jpg',
       'Chùa Dơi (45715215502).jpg. Tác giả: Tran Anh Khoa (zorrotran). Giấy phép: CC BY-SA 2.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-doi'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/54/Ch%C3%B9a_D%C6%A1i_%2845715215502%29.jpg'
  );

-- Chùa Khleang | Tọa độ: Wikidata Q11839840
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BB%95ng_ch%C3%ADnh_ch%C3%B9a_Khl%C3%A9ang.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Khleang',
       'chua-khleang',
       'Phường Sóc Trăng, Thành phố Cần Thơ',
       'Chùa Khleang là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Sóc Trăng, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.6101600,
       105.9767900,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-khleang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-khleang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/59/C%E1%BB%95ng_ch%C3%ADnh_ch%C3%B9a_Khl%C3%A9ang.jpg',
       'Cổng chính chùa Khléang.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-khleang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/59/C%E1%BB%95ng_ch%C3%ADnh_ch%C3%B9a_Khl%C3%A9ang.jpg'
  );

-- Khu bảo tồn thiên nhiên Lung Ngọc Hoàng | Tọa độ: Wikidata Q109429758
-- Ảnh: https://commons.wikimedia.org/wiki/File:Lung_Ngoc_Hoang_Trees.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Khu bảo tồn thiên nhiên Lung Ngọc Hoàng',
       'khu-bao-ton-thien-nhien-lung-ngoc-hoang',
       'Xã Phương Bình, Thành phố Cần Thơ',
       'Khu bảo tồn thiên nhiên Lung Ngọc Hoàng là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Phương Bình, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.7227500,
       105.6999167,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'khu-bao-ton-thien-nhien-lung-ngoc-hoang'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'khu-bao-ton-thien-nhien-lung-ngoc-hoang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/29/Lung_Ngoc_Hoang_Trees.jpg',
       'Lung Ngoc Hoang Trees.jpg. Tác giả: Kantcer. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'khu-bao-ton-thien-nhien-lung-ngoc-hoang'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/29/Lung_Ngoc_Hoang_Trees.jpg'
  );

-- Nhà cổ Bình Thủy | Tọa độ: OpenStreetMap node/1797968016
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nha_co_Binh_Thuy_1.jpg | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà cổ Bình Thủy',
       'nha-co-binh-thuy',
       'Phường Bình Thủy, Thành phố Cần Thơ',
       'Nhà cổ Bình Thủy là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Phường Bình Thủy, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0669960,
       105.7496309,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-co-binh-thuy'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-co-binh-thuy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e1/Nha_co_Binh_Thuy_1.jpg',
       'Nha co Binh Thuy 1.jpg. Tác giả: Daaé. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-co-binh-thuy'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e1/Nha_co_Binh_Thuy_1.jpg'
  );

-- Chùa Ông (Cần Thơ) | Tọa độ: OpenStreetMap node/1924771927
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_%C3%94ng_C%E1%BA%A7n_Th%C6%A1.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Ông (Cần Thơ)',
       'chua-ong-can-tho',
       'Phường Ninh Kiều, Thành phố Cần Thơ',
       'Chùa Ông (Cần Thơ) là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Ninh Kiều, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0341631,
       105.7885335,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-ong-can-tho'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-ong-can-tho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/64/Ch%C3%B9a_%C3%94ng_C%E1%BA%A7n_Th%C6%A1.jpg',
       'Chùa Ông Cần Thơ.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-ong-can-tho'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/64/Ch%C3%B9a_%C3%94ng_C%E1%BA%A7n_Th%C6%A1.jpg'
  );

-- Thiền viện Trúc Lâm Phương Nam | Tọa độ: OpenStreetMap node/4709395094
-- Ảnh: https://commons.wikimedia.org/wiki/File:Thien-vien-truc-lam-phuong-nam-4.jpg | Giấy phép: http://creativecommons.org/publicdomain/zero/1.0/deed.en
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Thiền viện Trúc Lâm Phương Nam',
       'thien-vien-truc-lam-phuong-nam',
       'Phường An Bình, Thành phố Cần Thơ',
       'Thiền viện Trúc Lâm Phương Nam là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường An Bình, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.9896795,
       105.7037191,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thien-vien-truc-lam-phuong-nam'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thien-vien-truc-lam-phuong-nam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/05/Thien-vien-truc-lam-phuong-nam-4.jpg',
       'Thien-vien-truc-lam-phuong-nam-4.jpg. Tác giả: Bennguyennnnn. Giấy phép: CC0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thien-vien-truc-lam-phuong-nam'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/05/Thien-vien-truc-lam-phuong-nam-4.jpg'
  );

-- Chùa Đất Sét | Tọa độ: Thông tư 12/2018/TT-BTNMT, https://vupc.mae.gov.vn/Data/files/12-2018-tt-btnmt.pdf
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_%C4%90%E1%BA%A5t_S%C3%A9t_S%C3%B3c_Tr%C4%83ng.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Đất Sét',
       'chua-dat-set',
       'Phường Sóc Trăng, Thành phố Cần Thơ',
       'Chùa Đất Sét là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Sóc Trăng, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.6155556,
       105.9783333,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-dat-set'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-dat-set'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/5/56/Ch%C3%B9a_%C4%90%E1%BA%A5t_S%C3%A9t_S%C3%B3c_Tr%C4%83ng.jpg',
       'Chùa Đất Sét Sóc Trăng.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-dat-set'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/5/56/Ch%C3%B9a_%C4%90%E1%BA%A5t_S%C3%A9t_S%C3%B3c_Tr%C4%83ng.jpg'
  );

-- Chùa Som Rong | Tọa độ: Thông tư 12/2018/TT-BTNMT, https://vupc.mae.gov.vn/Data/files/12-2018-tt-btnmt.pdf
-- Ảnh: https://commons.wikimedia.org/wiki/File:T%C6%B0%E1%BB%A3ng_ph%E1%BA%ADt_n%E1%BA%B1m_t%E1%BA%A1i_S%C3%B3c_Tr%C4%83ng_2.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Som Rong',
       'chua-som-rong',
       'Phường Sóc Trăng, Thành phố Cần Thơ',
       'Chùa Som Rong là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Sóc Trăng, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.6247222,
       105.9797222,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-som-rong'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-som-rong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/0/0a/T%C6%B0%E1%BB%A3ng_ph%E1%BA%ADt_n%E1%BA%B1m_t%E1%BA%A1i_S%C3%B3c_Tr%C4%83ng_2.jpg',
       'Tượng phật nằm tại Sóc Trăng 2.jpg. Tác giả: Huynhdat1909. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-som-rong'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/0/0a/T%C6%B0%E1%BB%A3ng_ph%E1%BA%ADt_n%E1%BA%B1m_t%E1%BA%A1i_S%C3%B3c_Tr%C4%83ng_2.jpg'
  );

-- Bến Ninh Kiều | Tọa độ: OpenStreetMap way/168524339
-- Ảnh: https://commons.wikimedia.org/wiki/File:B%E1%BA%BFn_Ninh_Ki%E1%BB%81u.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Bến Ninh Kiều',
       'ben-ninh-kieu',
       'Phường Ninh Kiều, Thành phố Cần Thơ',
       'Bến Ninh Kiều là công trình kiến trúc và điểm ngắm cảnh, tìm hiểu địa phương tại Phường Ninh Kiều, Thành phố Cần Thơ. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       10.0346125,
       105.7890882,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CTO'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'ben-ninh-kieu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('check-in')
WHERE d.slug = 'ben-ninh-kieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/2/24/B%E1%BA%BFn_Ninh_Ki%E1%BB%81u.jpg',
       'Bến Ninh Kiều.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'ben-ninh-kieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/2/24/B%E1%BA%BFn_Ninh_Ki%E1%BB%81u.jpg'
  );

-- ===== CMU | Tỉnh Cà Mau | 8 địa điểm =====

-- Mũi Cà Mau | Tọa độ: Wikidata Q1394226
-- Ảnh: https://commons.wikimedia.org/wiki/File:Mui_Ca_Mau_005.JPG | Giấy phép: 
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Mũi Cà Mau',
       'mui-ca-mau',
       'Xã Đất Mũi, Tỉnh Cà Mau',
       'Mũi Cà Mau là địa điểm cảnh quan ven biển hoặc mặt nước phục vụ tham quan tại Xã Đất Mũi, Tỉnh Cà Mau. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       8.6316667,
       104.7138889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CMU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'mui-ca-mau'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'mui-ca-mau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/8/81/Mui_Ca_Mau_005.JPG',
       'Mui Ca Mau 005.JPG. Tác giả: Ctvn wikiviet. Giấy phép: Public domain',
       1,
       0
FROM destinations d
WHERE d.slug = 'mui-ca-mau'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/8/81/Mui_Ca_Mau_005.JPG'
  );

-- Vườn quốc gia U Minh Hạ | Tọa độ: Wikidata Q3895714
-- Ảnh: https://commons.wikimedia.org/wiki/File:Chu%E1%BB%91i_t%E1%BA%A1i_r%E1%BB%ABng_U_Minh_h%E1%BA%A1.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn quốc gia U Minh Hạ',
       'vuon-quoc-gia-u-minh-ha',
       'Xã Khánh An, Tỉnh Cà Mau',
       'Vườn quốc gia U Minh Hạ là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Xã Khánh An, Tỉnh Cà Mau. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.2513889,
       104.9452778,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CMU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-quoc-gia-u-minh-ha'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-quoc-gia-u-minh-ha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1b/Chu%E1%BB%91i_t%E1%BA%A1i_r%E1%BB%ABng_U_Minh_h%E1%BA%A1.jpg',
       'Chuối tại rừng U Minh hạ.jpg. Tác giả: TuanUt. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-quoc-gia-u-minh-ha'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Chu%E1%BB%91i_t%E1%BA%A1i_r%E1%BB%ABng_U_Minh_h%E1%BA%A1.jpg'
  );

-- Hòn Đá Bạc | Tọa độ: Wikidata Q31982956
-- Ảnh: https://commons.wikimedia.org/wiki/File:C%E1%BA%A7u_b%C3%AA_t%C3%B4ng_%E1%BB%9F_H%C3%B2n_%C4%90%C3%A1_B%E1%BA%A1c.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Hòn Đá Bạc',
       'hon-da-bac',
       'Xã Đá Bạc, Tỉnh Cà Mau',
       'Hòn Đá Bạc là địa điểm tham quan cảnh quan và thiên nhiên tại Xã Đá Bạc, Tỉnh Cà Mau. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.1793000,
       104.8010300,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CMU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'hon-da-bac'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'hon-da-bac'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/e/e0/C%E1%BA%A7u_b%C3%AA_t%C3%B4ng_%E1%BB%9F_H%C3%B2n_%C4%90%C3%A1_B%E1%BA%A1c.jpg',
       'Cầu bê tông ở Hòn Đá Bạc.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'hon-da-bac'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e0/C%E1%BA%A7u_b%C3%AA_t%C3%B4ng_%E1%BB%9F_H%C3%B2n_%C4%90%C3%A1_B%E1%BA%A1c.jpg'
  );

-- Vườn chim Bạc Liêu | Tọa độ: Wikidata Q109916330
-- Ảnh: https://commons.wikimedia.org/wiki/File:Khu_b%E1%BA%A3o_t%E1%BB%93n_lo%C3%A0i_%E2%80%93_sinh_c%E1%BA%A3nh_V%C6%B0%E1%BB%9Dn_chim_B%E1%BA%A1c_Li%C3%AAu.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Vườn chim Bạc Liêu',
       'vuon-chim-bac-lieu',
       'Phường Hiệp Thành, Tỉnh Cà Mau',
       'Vườn chim Bạc Liêu là khu vực bảo tồn thiên nhiên và tham quan sinh thái tại Phường Hiệp Thành, Tỉnh Cà Mau. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.2424722,
       105.7178889,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CMU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'vuon-chim-bac-lieu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('thien-nhien', 'check-in')
WHERE d.slug = 'vuon-chim-bac-lieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/6/6d/Khu_b%E1%BA%A3o_t%E1%BB%93n_lo%C3%A0i_%E2%80%93_sinh_c%E1%BA%A3nh_V%C6%B0%E1%BB%9Dn_chim_B%E1%BA%A1c_Li%C3%AAu.jpg',
       'Khu bảo tồn loài – sinh cảnh Vườn chim Bạc Liêu.jpg. Tác giả: Huỳnh Hoàng Nhật Duy. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'vuon-chim-bac-lieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Khu_b%E1%BA%A3o_t%E1%BB%93n_lo%C3%A0i_%E2%80%93_sinh_c%E1%BA%A3nh_V%C6%B0%E1%BB%9Dn_chim_B%E1%BA%A1c_Li%C3%AAu.jpg'
  );

-- Tháp cổ Vĩnh Hưng | Tọa độ: Wikidata Q109438230
-- Ảnh: https://commons.wikimedia.org/wiki/File:Vinh_Hung_tower,_Vinh_Loi,_Bac_Lieu.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Tháp cổ Vĩnh Hưng',
       'thap-co-vinh-hung',
       'Xã Châu Thới, Tỉnh Cà Mau',
       'Tháp cổ Vĩnh Hưng là địa điểm tham quan di tích và tìm hiểu lịch sử – văn hóa tại Xã Châu Thới, Tỉnh Cà Mau. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.3930840,
       105.5781835,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CMU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'thap-co-vinh-hung'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'thap-co-vinh-hung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/1/1b/Vinh_Hung_tower%2C_Vinh_Loi%2C_Bac_Lieu.jpg',
       'Vinh Hung tower, Vinh Loi, Bac Lieu.jpg. Tác giả: Nguyễn Hoàng Nhật Thiên Nam ( talk · contribs ). Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'thap-co-vinh-hung'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Vinh_Hung_tower%2C_Vinh_Loi%2C_Bac_Lieu.jpg'
  );

-- Chùa Xiêm Cán | Tọa độ: Thông tư 11/2018/TT-BTNMT, https://vupc.mae.gov.vn/Data/files/11-2018-tt-btnmt.pdf
-- Ảnh: https://commons.wikimedia.org/wiki/File:Ch%C3%B9a_Xi%C3%AAm_C%C3%A1n_B%E1%BA%A1c_Li%C3%AAu.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Chùa Xiêm Cán',
       'chua-xiem-can',
       'Phường Hiệp Thành, Tỉnh Cà Mau',
       'Chùa Xiêm Cán là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Phường Hiệp Thành, Tỉnh Cà Mau. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.2547222,
       105.7961111,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CMU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'chua-xiem-can'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'chua-xiem-can'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/7f/Ch%C3%B9a_Xi%C3%AAm_C%C3%A1n_B%E1%BA%A1c_Li%C3%AAu.jpg',
       'Chùa Xiêm Cán Bạc Liêu.jpg. Tác giả: Huỳnh Hoàng Nhật Duy. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'chua-xiem-can'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7f/Ch%C3%B9a_Xi%C3%AAm_C%C3%A1n_B%E1%BA%A1c_Li%C3%AAu.jpg'
  );

-- Nhà thờ Tắc Sậy | Tọa độ: OpenStreetMap node/4278629792
-- Ảnh: https://commons.wikimedia.org/wiki/File:Nh%C3%A0_th%E1%BB%9D_T%E1%BA%AFc_S%E1%BA%ADy.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/3.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà thờ Tắc Sậy',
       'nha-tho-tac-say',
       'Xã Phong Thạnh, Tỉnh Cà Mau',
       'Nhà thờ Tắc Sậy là công trình văn hóa – tín ngưỡng và điểm tham quan kiến trúc tại Xã Phong Thạnh, Tỉnh Cà Mau. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.2217967,
       105.3974305,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CMU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-tho-tac-say'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-tho-tac-say'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/3/3e/Nh%C3%A0_th%E1%BB%9D_T%E1%BA%AFc_S%E1%BA%ADy.jpg',
       'Nhà thờ Tắc Sậy.jpg. Tác giả: Bùi Thụy Đào Nguyên. Giấy phép: CC BY-SA 3.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-tho-tac-say'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3e/Nh%C3%A0_th%E1%BB%9D_T%E1%BA%AFc_S%E1%BA%ADy.jpg'
  );

-- Nhà công tử Bạc Liêu | Tọa độ: Thông tư 11/2018/TT-BTNMT, https://vupc.mae.gov.vn/Data/files/11-2018-tt-btnmt.pdf
-- Ảnh: https://commons.wikimedia.org/wiki/File:D%E1%BB%A5ng_c%E1%BB%A5_trong_gia_%C4%91%C3%ACnh_c%C3%B4ng_t%E1%BB%AD_B%E1%BA%A1c_Li%C3%AAu.jpg | Giấy phép: https://creativecommons.org/licenses/by-sa/4.0
INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, opening_hours, ticket_price, status
)
SELECT p.id,
       'Nhà công tử Bạc Liêu',
       'nha-cong-tu-bac-lieu',
       'Phường Bạc Liêu, Tỉnh Cà Mau',
       'Nhà công tử Bạc Liêu là địa điểm tham quan văn hóa và tìm hiểu địa phương tại Phường Bạc Liêu, Tỉnh Cà Mau. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       9.2850000,
       105.7219444,
       NULL,
       NULL,
       'DRAFT'
FROM provinces p
WHERE p.code = 'CMU'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'nha-cong-tu-bac-lieu'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug IN ('van-hoa-tam-linh', 'check-in')
WHERE d.slug = 'nha-cong-tu-bac-lieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO destination_images (
    destination_id, image_url, caption, is_thumbnail, display_order
)
SELECT d.id,
       'https://upload.wikimedia.org/wikipedia/commons/7/7b/D%E1%BB%A5ng_c%E1%BB%A5_trong_gia_%C4%91%C3%ACnh_c%C3%B4ng_t%E1%BB%AD_B%E1%BA%A1c_Li%C3%AAu.jpg',
       'Dụng cụ trong gia đình công tử Bạc Liêu.jpg. Tác giả: TuanUt. Giấy phép: CC BY-SA 4.0',
       1,
       0
FROM destinations d
WHERE d.slug = 'nha-cong-tu-bac-lieu'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_images di
      WHERE di.destination_id = d.id
        AND di.image_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7b/D%E1%BB%A5ng_c%E1%BB%A5_trong_gia_%C4%91%C3%ACnh_c%C3%B4ng_t%E1%BB%AD_B%E1%BA%A1c_Li%C3%AAu.jpg'
  );


-- Nguồn tọa độ/ảnh: OpenStreetMap (https://www.openstreetmap.org/), Wikidata (https://www.wikidata.org/), Wikipedia tiếng Việt (https://vi.wikipedia.org/) và Wikimedia Commons (https://commons.wikimedia.org/); mã đối tượng hoặc trang ảnh cụ thể ghi ngay trước từng địa điểm.
-- Nguồn đối chiếu đơn vị hành chính 2025: https://github.com/thanglequoc/vietnamese-provinces-database và https://github.com/lamngockhuong/vietnam-3d-map (ranh giới giản lược; cần đối chiếu địa chỉ thực tế).
-- Nguồn dữ liệu bản đồ OSM: Geofabrik Vietnam extract ngày 29/12/2026, https://download.geofabrik.de/asia/vietnam.html. Dữ liệu OSM: © OpenStreetMap contributors, ODbL.
-- Nguồn tọa độ/ảnh: tên trang, mã Wikidata/OSM và giấy phép ảnh cụ thể đã ghi trước mỗi nhóm INSERT.
