-- Cập nhật ngày seed lễ hội theo mốc âm lịch 2027.
-- Vẫn ghi chú cần xác minh trước khi vận hành công khai.

UPDATE festivals
SET start_date = DATE '2027-02-11',
    end_date = DATE '2027-05-05'
WHERE name = 'Lễ hội chùa Hương';

UPDATE festivals
SET start_date = DATE '2027-02-15',
    end_date = DATE '2027-05-05'
WHERE name = 'Lễ hội Yên Tử';

UPDATE festivals
SET start_date = DATE '2027-02-17',
    end_date = DATE '2027-02-18'
WHERE name = 'Hội Lim';
