-- Giai đoạn 7: địa điểm tổ chức Hội Lim theo nguồn công khai.
-- Địa điểm: Đồi Lim / núi Hồng Vân, xã Tiên Du, tỉnh Bắc Ninh.
-- Giá vé, giờ mở cửa và ảnh để trống vì chưa xác minh / chưa có ảnh được cấp quyền.

INSERT INTO destinations (
    province_id, name, slug, address, description, latitude, longitude, status
)
SELECT p.id,
       'Đồi Lim',
       'doi-lim',
       'Núi Hồng Vân (Đồi Lim), xã Tiên Du, tỉnh Bắc Ninh',
       'Đồi Lim, còn gọi là núi Hồng Vân, thuộc xã Tiên Du, tỉnh Bắc Ninh, là không gian tổ chức Hội Lim. Thông tin tham quan cần được xác minh trước khi vận hành công khai.',
       21.1418950,
       106.0202010,
       'PUBLISHED'
FROM provinces p
WHERE p.code = 'BNI'
  AND NOT EXISTS (
      SELECT 1 FROM destinations d WHERE d.slug = 'doi-lim'
  );

INSERT INTO destination_categories (destination_id, category_id)
SELECT d.id, c.id
FROM destinations d
JOIN categories c ON c.slug = 'van-hoa-tam-linh'
WHERE d.slug = 'doi-lim'
  AND NOT EXISTS (
      SELECT 1
      FROM destination_categories dc
      WHERE dc.destination_id = d.id AND dc.category_id = c.id
  );

INSERT INTO festival_destinations (festival_id, destination_id)
SELECT f.id, d.id
FROM festivals f
JOIN destinations d ON d.slug = 'doi-lim'
WHERE f.name = 'Hội Lim'
  AND NOT EXISTS (
      SELECT 1
      FROM festival_destinations fd
      WHERE fd.festival_id = f.id AND fd.destination_id = d.id
  );
