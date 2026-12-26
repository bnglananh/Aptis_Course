# Kiểm thử, Vận hành & Sao lưu (Testing & Ops)

## 1. Checklist kiểm thử bắt buộc
1. **Xác thực & phân quyền:** Đăng nhập đúng/sai; Learner không xem được attempt/feedback/audio của learner khác kể cả khi đổi ID; Admin không xem được bài/audio riêng tư của learner.
2. **Chấm khách quan & Snapshot:** Đúng/sai/bỏ trống cho MCQ, Ordering, Matching, Fill-in-blank; Admin sửa đề không làm đổi kết quả bài đã nộp; không lộ `answerKey` trước khi nộp.
3. **Timer & Đồng bộ:** Server tạo `serverDeadline`; kiểm tra quá hạn, gửi trùng (idempotency), refresh khôi phục câu đã lưu trên server.
4. **Writing & AI:** Đếm từ, tự lưu, chống prompt injection, validate JSON schema, giới hạn quota/ngày, yêu cầu đồng ý (consent) trước khi gọi AI.
5. **Speaking & Media:** Giới hạn file 10MB, kiểm tra MIME, lưu private, chỉnh sửa transcript ở chế độ học (giữ nguyên bản gốc), xóa audio, không bịa điểm phát âm.
6. **Listening:** Giới hạn số lượt nghe theo cấu hình, ẩn transcript trong chế độ thi.
7. **Vocabulary:** Đa nghĩa (`word_senses`), nhiều-nhiều topic, lịch ôn độc lập giữa 2 người dùng.

## 2. Sao lưu & Khôi phục (Backup / Restore)
### Sao lưu PostgreSQL
```bash
docker exec aptis-postgres pg_dump -U aptis_user -Fc aptis_study > backup_$(date +%Y%m%d).dump
```
### Khôi phục PostgreSQL
```bash
docker exec -i aptis-postgres pg_restore -U aptis_user -d aptis_study --clean --if-exists < backup_YYYYMMDD.dump
```
### Sao lưu MinIO
Sử dụng `mc mirror` từ bucket `aptis-private-media` sang thư mục backup mã hóa định kỳ. Chính sách đề xuất: tự động dọn audio quá 30 ngày (cấu hình qua `MEDIA_AUDIO_RETENTION_DAYS`).
