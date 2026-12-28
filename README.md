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
- Phạm vi dữ liệu mẫu Giai đoạn 3: miền Bắc. Schema vẫn hỗ trợ toàn quốc.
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

## Kiểm thử

```powershell
.\mvnw.cmd test
```
