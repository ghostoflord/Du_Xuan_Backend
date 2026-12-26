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
- Giai đoạn 2 chưa seed tỉnh/thành vì phạm vi địa lý còn mở.
- Giai đoạn 2 seed 5 danh mục từ đề xuất: thiên nhiên, văn hóa – tâm linh, vui chơi, ẩm thực, check-in.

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

Không xóa tỉnh. Admin đổi `ACTIVE`/`INACTIVE`. Khi có bảng `destinations`, khóa ngoại sẽ RESTRICT nếu tỉnh còn địa điểm.

## Kiểm thử

```powershell
.\mvnw.cmd test
```
