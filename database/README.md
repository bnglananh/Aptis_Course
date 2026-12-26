# Database Migrations

Toàn bộ schema và dữ liệu mẫu ban đầu được quản lý tập trung bằng **Flyway** tại:
`backend/src/main/resources/db/migration/`

- `V1__init_schema.sql`: Toàn bộ bảng quan hệ (users/roles, lessons, vocabulary, questions/exams/versions, attempts, submissions, ai_jobs/feedback, templates, media_assets, audit_events, ai_usage).
- `V2__seed_pilot_content.sql`: Dữ liệu mẫu pilot đã biên soạn (5 bài lý thuyết, câu hỏi Grammar/Vocabulary, 2 bài Reading đầy đủ dạng, 2 bài Listening, 2 task Writing, 2 task Speaking, khung sườn B1/B2, từ vựng mẫu nhiều nghĩa & nhiều topic, rubric v1.0).

Lưu ý: Tài khoản demo được khởi tạo thông qua `DemoDataInitializer` sử dụng `PasswordEncoder` (BCrypt) và mật khẩu cấu hình qua biến môi trường (`APP_SEED_*`), không lưu mật khẩu thuần trong SQL migration.
