# Du Xuân Backend

REST API cho nền tảng khám phá địa điểm và lập kế hoạch du lịch Du Xuân.

## Công nghệ

- Java 21, Spring Boot 4.2.1 (tài liệu ghi Spring Boot 3; chủ dự án chốt giữ phiên bản trong `pom.xml`)
- MySQL 8, Flyway
- Spring Security + JWT trong cookie httpOnly `duxuan_access_token`

## Chạy local

1. Tạo database MySQL `duxuan`.
2. Sao chép cấu hình máy vào `src/main/resources/application-dev.properties` (file này không commit):

```properties
spring.jpa.hibernate.ddl-auto=validate
spring.datasource.url=jdbc:mysql://localhost:3306/duxuan
spring.datasource.username=root
spring.datasource.password=YOUR_PASSWORD
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
```

3. Chạy:

```powershell
.\mvnw.cmd spring-boot:run
```

- Health: `GET http://localhost:8080/api/health`
- Swagger: `http://localhost:8080/swagger-ui.html`

Tài khoản ADMIN được tạo khi khởi động nếu chưa có:

- Email: `admin@duxuan.vn`
- Mật khẩu: `Admin@123456`

## Quyết định đã chốt

- Role MVP: `USER` / `ADMIN`. Chưa dùng `SUPER_ADMIN`.
- JWT lưu cookie httpOnly, frontend gửi `credentials: 'include'`.
- Avatar hiện chỉ lưu URL, chưa upload ảnh.
- Admin khóa/mở khóa User (`ACTIVE`/`BLOCKED`), không xóa vật lý.
- Chưa đổi mật khẩu trong MVP.
- Giai đoạn 2 seed 5 danh mục từ đề xuất: thiên nhiên, văn hóa – tâm linh, vui chơi, ẩm thực, check-in.
- Phạm vi dữ liệu mẫu: 34 tỉnh/thành theo danh mục từ 1/7/2025. Có 10 địa điểm `PUBLISHED` và 321 địa điểm `DRAFT` toàn quốc; khách chỉ thấy nội dung đã công bố.
- Quyền đăng địa điểm MVP: chỉ Admin biên tập và xuất bản.
- Ảnh địa điểm upload local vào thư mục `uploads/`, DB lưu `image_url`. Tối đa 5MB, JPEG/PNG/WEBP.
- Không xóa vật lý địa điểm; Admin đổi `DRAFT` / `PUBLISHED` / `INACTIVE`.
- Giá vé và giờ mở cửa dữ liệu mẫu để trống vì chưa xác minh.
- Lễ hội MVP: một khoảng `start_date`/`end_date`, chưa có `festival_occurrences`.
- Ảnh lễ hội upload local, DB lưu `image_url`. Trạng thái `DRAFT` / `PUBLISHED` / `CANCELLED`.

## API Giai đoạn 1

| Method | Endpoint | Quyền |
| --- | --- | --- |
| POST | `/api/auth/register` | Public |
| POST | `/api/auth/login` | Public |
| POST | `/api/auth/logout` | Public |
| GET | `/api/users/me` | Đã đăng nhập |
| PUT | `/api/users/me` | Đã đăng nhập |
| GET | `/api/admin/users` | ADMIN |
| GET | `/api/admin/users/{id}` | ADMIN |
| PUT | `/api/admin/users/{id}` | ADMIN |
| PATCH | `/api/admin/users/{id}/status` | ADMIN |

## API Giai đoạn 2

Public chỉ trả tỉnh `ACTIVE`. Danh mục không có cột status trong thiết kế DB.

| Method | Endpoint | Quyền |
| --- | --- | --- |
| GET | `/api/provinces` | Public |
| GET | `/api/provinces/{id}` | Public |
| GET | `/api/categories` | Public |
| GET | `/api/categories/{id}` | Public |
| GET | `/api/admin/provinces` | ADMIN |
| GET | `/api/admin/provinces/{id}` | ADMIN |
| POST | `/api/admin/provinces` | ADMIN |
| PUT | `/api/admin/provinces/{id}` | ADMIN |
| PATCH | `/api/admin/provinces/{id}/status` | ADMIN |
| GET | `/api/admin/categories` | ADMIN |
| GET | `/api/admin/categories/{id}` | ADMIN |
| POST | `/api/admin/categories` | ADMIN |
| PUT | `/api/admin/categories/{id}` | ADMIN |
| DELETE | `/api/admin/categories/{id}` | ADMIN |

Không xóa tỉnh. Admin đổi `ACTIVE`/`INACTIVE`. Khóa ngoại `destinations.province_id` RESTRICT nếu tỉnh còn địa điểm.

## API Giai đoạn 3

Public chỉ trả địa điểm `PUBLISHED` thuộc tỉnh `ACTIVE`. Địa điểm mới tạo ở trạng thái `DRAFT`.

| Method | Endpoint | Quyền |
| --- | --- | --- |
| GET | `/api/destinations` | Public |
| GET | `/api/destinations/{id}` | Public |
| GET | `/uploads/**` | Public |
| GET | `/api/admin/destinations` | ADMIN |
| GET | `/api/admin/destinations/{id}` | ADMIN |
| POST | `/api/admin/destinations` | ADMIN |
| PUT | `/api/admin/destinations/{id}` | ADMIN |
| PATCH | `/api/admin/destinations/{id}/status` | ADMIN |
| POST | `/api/admin/destinations/{id}/images` | ADMIN |
| PATCH | `/api/admin/destinations/{id}/images/{imageId}` | ADMIN |
| DELETE | `/api/admin/destinations/{id}/images/{imageId}` | ADMIN |

Query danh sách: `q`, `provinceId`, `categoryId`, `page`, `size`. Admin thêm `status`.

## API Giai đoạn 4

Public chỉ trả lễ hội `PUBLISHED`. Lễ hội mới tạo ở trạng thái `DRAFT`. MVP lưu một khoảng `start_date`/`end_date`, chưa quản lý nhiều kỳ theo năm.

| Method | Endpoint | Quyền |
| --- | --- | --- |
| GET | `/api/festivals` | Public |
| GET | `/api/festivals/{id}` | Public |
| GET | `/api/admin/festivals` | ADMIN |
| GET | `/api/admin/festivals/{id}` | ADMIN |
| POST | `/api/admin/festivals` | ADMIN |
| PUT | `/api/admin/festivals/{id}` | ADMIN |
| PATCH | `/api/admin/festivals/{id}/status` | ADMIN |
| POST | `/api/admin/festivals/{id}/image` | ADMIN |

Query danh sách: `q`, `page`, `size`. Admin thêm `status`. Ảnh lễ hội upload local, tối đa 5MB. Không xóa vật lý; Admin đổi `DRAFT` / `PUBLISHED` / `CANCELLED`.

## API Giai đoạn 5

Migration `V6__create_itineraries.sql` tạo `itineraries` và `itinerary_items`. Mọi API yêu cầu đăng nhập và chỉ chủ sở hữu được truy cập lịch trình của mình, kể cả với tài khoản Admin. MVP chỉ hỗ trợ lịch trình riêng tư; chia sẻ để phiên bản sau.

| Method | Endpoint | Mục đích |
| --- | --- | --- |
| GET | /api/itineraries/my | Danh sách lịch trình của tôi (`page`, `size`) |
| POST | /api/itineraries | Tạo lịch trình |
| GET | /api/itineraries/{id} | Chi tiết lịch trình và các điểm tham quan |
| PUT | /api/itineraries/{id} | Sửa lịch trình |
| DELETE | /api/itineraries/{id} | Xóa lịch trình và các điểm tham quan trong đó |
| POST | /api/itineraries/{id}/items | Thêm địa điểm đã công bố |
| PUT | /api/itineraries/{id}/items/{itemId} | Sửa ngày, giờ, thời lượng, ghi chú hoặc địa điểm |
| DELETE | /api/itineraries/{id}/items/{itemId} | Xóa điểm tham quan |
| PUT | /api/itineraries/{id}/items/order | Sắp xếp lại các điểm trong một ngày (`visitDate`, `itemIds`) |

Ngày tham quan phải nằm trong khoảng ngày của chuyến đi. Nếu đổi ngày chuyến đi khiến một điểm nằm ngoài khoảng mới, API từ chối cập nhật. Xóa lịch trình không xóa địa điểm.

## API Giai đoạn 6

Migration `V7__create_expenses_favorites.sql` tạo `expenses` và `favorites`. Tất cả API dưới đây yêu cầu đăng nhập và chỉ truy cập dữ liệu của chính người dùng.

| Method | Endpoint | Mục đích |
| --- | --- | --- |
| GET | /api/itineraries/{itineraryId}/expenses | Danh sách khoản chi |
| GET | /api/itineraries/{itineraryId}/expenses/summary | Tổng chi phí theo chuyến đi và nhóm |
| GET | /api/itineraries/{itineraryId}/expenses/{expenseId} | Chi tiết khoản chi |
| POST | /api/itineraries/{itineraryId}/expenses | Thêm khoản chi |
| PUT | /api/itineraries/{itineraryId}/expenses/{expenseId} | Sửa khoản chi |
| DELETE | /api/itineraries/{itineraryId}/expenses/{expenseId} | Xóa khoản chi |
| GET | /api/itineraries/{id}/map | Các điểm tham quan và tọa độ để hiển thị bản đồ |
| GET | /api/favorites | Danh sách địa điểm yêu thích (`page`, `size`) |
| GET | /api/favorites/ids | ID các địa điểm đã lưu |
| POST | /api/favorites/{destinationId} | Lưu địa điểm đã công bố |
| DELETE | /api/favorites/{destinationId} | Bỏ lưu địa điểm |

Danh sách và tổng hợp chi phí nhận bộ lọc `expenseType` (`PLANNED`, `ACTUAL`) và `category` (`TRANSPORT`, `FOOD`, `TICKET`, `HOTEL`, `OTHER`). Số tiền không âm. Ngày chi có thể nằm ngoài thời gian chuyến đi để ghi nhận khoản thanh toán trước. Xóa lịch trình sẽ xóa các khoản chi của lịch trình đó.

Địa điểm yêu thích hoặc điểm tham quan không còn công bố sẽ ẩn thông tin chi tiết. Điểm thiếu hoặc sai tọa độ trả về tọa độ `null`. Thêm và bỏ lưu yêu thích nhiều lần không tạo dữ liệu trùng.

## Triển khai Giai đoạn 7 bằng Docker

Đặt hai repo cạnh nhau: `duxuan_backend` và `duxuan_frontend`. Nếu Frontend ở vị trí khác, đổi `FRONTEND_CONTEXT`. Nginx phục vụ Frontend và chuyển `/api`, `/uploads` tới Backend trên cùng domain. MySQL và Backend không mở cổng ra ngoài.

1. Trong `duxuan_backend`, sao chép `.env.example` thành `.env`.
2. Thay các giá trị `CHANGE_...`. Tạo JWT secret bằng `openssl rand -hex 32`. Mật khẩu Admin production cần ít nhất 12 ký tự.
3. Chạy:

```bash
docker compose up -d --build --wait
```

Mở `http://localhost`. Nếu đổi `HTTP_PORT`, đổi luôn `CORS_ALLOWED_ORIGINS`. Flyway tự tạo database và dữ liệu mẫu hiện có. Database Docker là database mới, không tự sao chép dữ liệu MySQL local.

### HTTPS trên VPS

Trỏ DNS của domain về VPS và mở cổng 80, 443.

1. Trong `.env`, đặt `DOMAIN`, `HTTP_PORT=80`, `HTTPS_PORT=443`, `CORS_ALLOWED_ORIGINS=https://ten-domain`. Giữ `HTTPS_ENABLED=false` và chạy `docker compose up -d --build`.
2. Cấp chứng chỉ lần đầu:

```bash
docker compose --profile https run --rm --entrypoint certbot certbot certonly --webroot -w /var/www/certbot -d ten-domain --email email@example.com --agree-tos --no-eff-email
```

3. Đặt `HTTPS_ENABLED=true`, `COOKIE_SECURE=true`, rồi chạy:

```bash
docker compose --profile https up -d --build
```

Certbot tự gia hạn. Thêm cron trên VPS để Nginx nạp chứng chỉ mới, ví dụ `0 3 * * * cd /duong-dan/duxuan_backend && docker compose exec -T frontend nginx -s reload`.

Profile `prod` từ chối khởi động nếu JWT secret quá ngắn, mật khẩu Admin không an toàn hoặc CORS dùng `*`. Swagger được tắt trong production.

### Sao lưu và khôi phục

Service `backup` sao lưu database và ảnh khi khởi động và sau mỗi 24 giờ vào `backups/`, mặc định giữ 14 ngày. Nên chép thêm bản sao lưu sang máy khác.

```bash
docker compose exec -T backup /bin/bash /usr/local/bin/duxuan-backup once
```

Khôi phục trên Linux, thay tên file tương ứng. Thao tác này ghi đè dữ liệu hiện có:

```bash
docker compose stop backend
gunzip -c backups/duxuan-YYYYMMDD-HHMMSS.sql.gz | docker compose exec -T mysql sh -c 'MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql -uroot "$MYSQL_DATABASE"'
docker compose run --rm --no-deps --user root --entrypoint sh -v "$PWD/backups:/restore:ro" backend -c 'tar -xzf /restore/uploads-YYYYMMDD-HHMMSS.tar.gz -C /app/uploads && chown -R duxuan:duxuan /app/uploads'
docker compose start backend
```

### GitHub Actions

Workflow chạy test và build cho pull request, nhánh `master` và `feature/**`. Để triển khai lên VPS, tạo GitHub Environment `production` trong cả hai repo với secrets: `VPS_HOST`, `VPS_USER`, `VPS_SSH_KEY`, `VPS_KNOWN_HOSTS`, `VPS_DEPLOY_PATH`. Thư mục `VPS_DEPLOY_PATH` chứa hai repo đã clone và file `.env` của Backend. Chạy thủ công workflow trên nhánh `master` và chọn `deploy`.

Dữ liệu mẫu hiện có trong các migration. Trước khi phát hành, Admin cần xác minh giá vé, giờ mở cửa và thông tin địa điểm, lễ hội qua trang quản trị.

## Kiểm thử

```powershell
.\mvnw.cmd test
```
