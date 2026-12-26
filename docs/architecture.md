# Kiến trúc hệ thống Aptis Study

## 1. Tổng quan
- **Kiến trúc:** Modular Monolith (1 Spring Boot backend + 1 PostgreSQL + S3-compatible private object storage + Angular SPA).
- **Mục tiêu:** Ứng dụng luyện tập độc lập Aptis ESOL General (B1/B2) cho nhóm 6 người học. Không phải sản phẩm hay điểm thi chính thức của British Council.
- **Ba loại kết quả tách biệt:**
  1. **Điểm khách quan:** Số câu đúng/tổng số câu do hệ thống tính chính xác từ `answer_keys` trong snapshot phiên bản đề. Không quy đổi sang thang 0–50 hoặc cam kết CEFR.
  2. **Nhận xét AI (ước lượng):** Dùng rubric nội bộ thang 0–4 cho Writing và Speaking (chỉ phân tích transcript trừ khi có dịch vụ phân tích âm thanh được kiểm chứng).
  3. **Điểm chính thức:** Chỉ do đơn vị tổ chức thi công bố.

## 2. Cấu trúc module Backend (`vn.aptisstudy`)
- `config`: Security, JWT, CORS, Async executor, S3/Storage, AI provider config, OpenAPI.
- `auth`: Đăng nhập/đăng xuất, quản lý người dùng (do Admin tạo, không đăng ký công khai), RBAC (`LEARNER`, `ADMIN`), kiểm tra quyền sở hữu.
- `learning`: Bài học lý thuyết theo kỹ năng/part, tiến độ học, khung sườn (templates) B1/B2.
- `vocabulary`: Chủ đề, mục từ nhiều nghĩa (`word_senses`), quan hệ từ (synonym/antonym/collocation), bộ từ cá nhân, lịch ôn lặp lại 0–4 (1/3/7/14/30 ngày).
- `exams`: Ngân hàng câu hỏi, phiên bản đề (`exam_versions`), snapshot khi bắt đầu attempt, server-side deadline, lưu tự động, chấm điểm khách quan, ẩn answer key trước khi nộp.
- `submissions`: Bài viết Writing (tự lưu, đếm từ, snapshot), bài nói Speaking (audio private, STT transcript gốc & bản chỉnh sửa).
- `ai`: Hàng đợi chấm bài bất đồng bộ (`ai_jobs`), idempotency key unique tại DB, validate JSON schema, quota hàng ngày theo user, consent trước khi gửi dữ liệu ra ngoài, thống kê `ai_usage`.
- `media`: Lưu trữ file audio riêng tư (MinIO/S3 hoặc local private fallback trong dev), giới hạn 10MB, kiểm tra MIME, xóa file theo yêu cầu người dùng.
- `common`: Chuẩn lỗi `{code, message, requestId}`, audit events, DTO dùng chung.

## 3. Bảo mật & Quyền riêng tư
- Mọi endpoint riêng tư kiểm tra JWT + ownership (`user_id == currentUser.id`).
- Admin quản lý nội dung và tài khoản, **không mặc định đọc bài làm hoặc nghe audio của learner**.
- API key AI/STT chỉ nằm ở biến môi trường backend; frontend tuyệt đối không gọi trực tiếp provider với secret.
- Dữ liệu người học trong prompt AI được bọc trong thẻ `<student_answer>...</student_answer>` và hệ thống chỉ dẫn bỏ qua mọi câu lệnh nằm bên trong bài làm (chống prompt injection).
