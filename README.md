# Aptis Study — Web học Aptis ESOL General tích hợp AI

Ứng dụng luyện tập **Aptis ESOL General** (mục tiêu B1, mở rộng B2) dành cho nhóm 6 người học, xây dựng theo kiến trúc **Modular Monolith**.

> **Tuyên bố miễn trừ:** Đây là sản phẩm luyện tập độc lập, **không phải** sản phẩm hay điểm thi chính thức của British Council. Điểm khách quan chỉ phản ánh số câu đúng/tổng số câu; nhận xét AI cho Writing/Speaking chỉ mang tính ước lượng tham khảo.

## Công nghệ sử dụng
- **Frontend:** Angular 20 + TypeScript + NG-ZORRO (`ng-zorro-antd`)
- **Backend:** Java 17 + Spring Boot 3 (Spring Security, Spring Data JPA, Bean Validation, Flyway)
- **Database:** PostgreSQL 16
- **Object Storage:** S3-compatible / MinIO (local)
- **AI / STT:** Configurable provider (`mock` mặc định an toàn offline, hỗ trợ `gemini` qua API key backend)
- **Triển khai:** Docker Compose

## Cài đặt & Chạy nhanh

### 1. Cấu hình biến môi trường
```bash
cp .env.example .env
# Chỉnh sửa .env (không bao giờ commit file .env lên Git)
```

### 2. Chạy bằng Docker Compose
```bash
docker compose up --build -d
```
- Frontend: `http://localhost:4200`
- Backend API: `http://localhost:8080/api/v1`
- MinIO Console: `http://localhost:9001`

### 3. Chạy phát triển cục bộ (không cần Docker cho test)
**Backend:**
```bash
cd backend
./mvnw test
./mvnw spring-boot:run
```
**Frontend:**
```bash
cd frontend
npm install
npm start
```

## Tài khoản demo (khi `APP_SEED_DEMO_ENABLED=true`)
Mật khẩu lấy từ `.env` (`APP_SEED_ADMIN_PASSWORD` / `APP_SEED_LEARNER_PASSWORD`). Nếu chưa tạo `.env`, hệ thống dùng mật khẩu mặc định cho môi trường dev cục bộ:

| Vai trò | Email đăng nhập | Mật khẩu mặc định (dev) |
|---|---|---|
| Admin (`ADMIN`, `LEARNER`) | `admin@aptisstudy.local` | `Admin@123456` |
| Learner 1 (Lan Anh) | `lananh@aptisstudy.local` | `Learner@123456` |
| Learner 2 (Tâm) | `minh@aptisstudy.local` | `Learner@123456` |
| Learner 3 (Hùng Trần) | `hung@aptisstudy.local` | `Learner@123456` |
| Learner 4 (Thảo Lê) | `thao@aptisstudy.local` | `Learner@123456` |
| Learner 5 (Nam Phạm) | `nam@aptisstudy.local` | `Learner@123456` |
| Learner 6 (Linh Võ) | `linh@aptisstudy.local` | `Learner@123456` |

> **Lưu ý khi chạy từ IntelliJ IDEA:** Nếu đang bật toàn bộ stack bằng Docker Compose, hãy dừng container backend (`docker compose stop backend`) để tránh trùng cổng `8080`, và đảm bảo Project SDK / Language Level trong IntelliJ chọn **JDK 17**.

## Tài liệu chi tiết
- [Kiến trúc hệ thống](docs/architecture.md)
- [Rubric nội bộ & Schema AI](docs/rubric.md)
- [Kiểm thử & Vận hành](docs/testing-and-ops.md)
- [Database Migrations](database/README.md)
