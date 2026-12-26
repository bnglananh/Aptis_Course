# Bộ Kiểm Thử Nghiệp Vụ — Aptis Study

Thư mục này chứa tài liệu ma trận ca kiểm thử (Test Case Matrix) và bộ kiểm thử tự động E2E chạy trực tiếp trên hệ thống thực tế (`http://localhost:4200`), kết hợp cùng bộ JUnit 5 / MockMvc tại `backend/src/test/java/vn/aptisstudy/`.

## 1. Ma trận Ca kiểm thử Nghiệp vụ (32 Test Cases)

| Mã TC | Nhóm nghiệp vụ | Nội dung kiểm chứng | Tự động hóa |
|---|---|---|---|
| TC-01 | Auth & RBAC | Đăng nhập đúng trả JWT + profile; sai mật khẩu trả `401` | JUnit + E2E |
| TC-02 | Auth & RBAC | Tài khoản bị khóa (`active=false`) không thể đăng nhập (`403`) | JUnit + E2E |
| TC-03 | Auth & RBAC | Learner gọi `/admin/**` bị chặn (`403`) | JUnit + E2E |
| TC-04 | Privacy | Learner B không xem được Attempt, Writing, Speaking, Audio của Learner A (`403`) | JUnit + E2E |
| TC-05 | Privacy | Admin không mặc định xem được bài làm / audio riêng tư của Learner (`403`) | JUnit + E2E |
| TC-06 | Lessons & CMS | Learner chỉ thấy bài `PUBLISHED`, không thấy bài `DRAFT` | JUnit + E2E |
| TC-07 | Lessons & CMS | Admin tạo `DRAFT` → chuyển `REVIEW` → `PUBLISHED` → Learner thấy và đánh dấu hoàn thành | JUnit + E2E |
| TC-08 | Templates | Lọc khung sườn theo kỹ năng (`SPEAKING`/`WRITING`) và mức độ (`B1`/`B2`) | E2E |
| TC-09 | Vocabulary | Đủ 12 topic và 70+ từ vựng; lọc theo topic, mức độ và tìm kiếm tiếng Việt/Anh | JUnit + E2E |
| TC-10 | Vocabulary SRS | Từ nhiều nghĩa (`bank` có 2 nghĩa) hiển thị đủ `word_senses` | JUnit + E2E |
| TC-11 | Vocabulary SRS | Ôn đúng tăng mức `0→1→2→3→4` (trần ở 4); ôn sai reset về `0` và hẹn +1 ngày | JUnit |
| TC-12 | Vocabulary SRS | Lịch ôn độc lập giữa 2 người học; không sửa/ôn hộ từ của người khác (`404`) | JUnit + E2E |
| TC-13 | Exams Security | `POST /exams/{id}/attempts` & `GET /attempts/{id}` không lộ `correctPayloadJson` / `audioTranscript` | JUnit + E2E |
| TC-14 | Exams Security | Chưa nộp bài không được xem `/attempts/{id}/result` (`403`) | JUnit + E2E |
| TC-15 | Snapshot | Sửa `answer_keys` trong DB sau khi bắt đầu làm bài KHÔNG làm thay đổi kết quả bài cũ | JUnit |
| TC-16 | Objective Grading | Chấm chính xác `MCQ`, `ORDERING`, `MATCHING`, `FILL_BLANK` (bỏ khoảng trắng, case) | JUnit + E2E |
| TC-17 | Objective Grading | Không tự động chấm `WRITING`/`SPEAKING` bằng so chuỗi máy móc | JUnit |
| TC-18 | Attempt State | Bài đã nộp không thể sửa đáp án (`409 ATTEMPT_CLOSED`) | JUnit + E2E |
| TC-19 | Idempotency | Bắt đầu attempt cùng `idempotencyKey` trả về đúng attempt cũ, không tạo trùng | JUnit + E2E |
| TC-20 | Listening | `POST /attempts/{id}/questions/{qId}/play` trả đúng đoạn thoại từng câu (Q1 ≠ Q2) | JUnit + E2E |
| TC-21 | Listening | Chế độ `EXAM` chặn lượt nghe thứ 3 (`400 MAX_PLAYS_EXCEEDED`); `STUDY` không bị chặn | JUnit + E2E |
| TC-22 | Listening | Transcript Listening chỉ xuất hiện trong `/result` sau khi nộp bài | JUnit + E2E |
| TC-23 | Writing | Tạo nháp → cập nhật nháp → nộp bài → tính `wordCount` chính xác | JUnit + E2E |
| TC-24 | Writing | Bài đã nộp không được ghi đè (`409 ALREADY_SUBMITTED`); phải tạo lần nộp mới | JUnit + E2E |
| TC-25 | AI Guardrails | Chưa đồng ý AI Consent bị chặn chấm AI (`403`) | JUnit |
| TC-26 | AI Guardrails | Cùng `Idempotency-Key` trả về cùng `AiJob`, không trừ quota 2 lần | JUnit |
| TC-27 | AI Guardrails | Vượt hạn mức ngày (`5/5`) bị chặn `429 QUOTA_EXCEEDED`; lượt lỗi không trừ quota | JUnit |
| TC-28 | AI Kill-switch | Admin tắt AI toàn hệ thống → chấm AI trả `409 AI_DISABLED`, học & thi khách quan vẫn chạy bình thường | JUnit + E2E |
| TC-29 | Speaking Media | Từ chối file sai MIME (`text/plain`) và file rỗng (`400`) | JUnit + E2E |
| TC-30 | Speaking Flow | Upload audio riêng tư → người khác bị chặn `/media/{id}/stream` (`403`) → xóa audio sạch | JUnit + E2E |
| TC-31 | Speaking STT & AI | Phiên âm giữ `originalTranscript`, sửa lưu `editedTranscript` + tăng version; phản hồi AI ghi rõ `KHÔNG đánh giá phát âm` | JUnit |
| TC-32 | Progress | Dashboard tách biệt điểm khách quan với lượt phản hồi AI ước lượng, không tự quy đổi CEFR | JUnit + E2E |

## 2. Cách chạy kiểm thử

### A. Chạy bộ JUnit 5 / MockMvc (Backend — chạy trên H2 độc lập, không tốn phí AI)
```powershell
cd backend
.\mvnw.cmd test
```

### B. Chạy bộ E2E Python trực tiếp trên hệ thống Docker đang chạy (`http://localhost:4200`)
```powershell
python test/run_e2e_suite.py
```
*(Mặc định kiểm thử toàn bộ luồng thật mà không tiêu tốn quota Gemini trả phí; nếu muốn test thêm 1 lượt chấm AI thật, chạy `python test/run_e2e_suite.py --include-live-ai`.)*
