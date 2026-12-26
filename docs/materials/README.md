# Kho tài liệu ôn thi Aptis ESOL General (B1–B2)

Toàn bộ tài liệu từ Google Drive đã được xuất, làm sạch (loại bỏ chuỗi ảnh base64 nặng) và lưu dưới dạng Markdown (`.md`) tại thư mục này để tra cứu lâu dài và đồng bộ lên nền tảng web **Aptis Study**.

## Danh mục tài liệu đã lưu

| STT | File | Nội dung chính |
|---:|---|---|
| 01 | [01_cam_nang_chien_luoc_lo_trinh_25_ngay.md](01_cam_nang_chien_luoc_lo_trinh_25_ngay.md) | Cấu trúc đề, thang điểm CEFR, chiến lược 5 kỹ năng và lộ trình ôn 25 ngày |
| 02 | [02_ngan_hang_bai_tap_theo_chu_de.md](02_ngan_hang_bai_tap_theo_chu_de.md) | Ngân hàng chủ đề Speaking, Writing, Listening, Reading và 40 collocations |
| 03 | [03_de_thi_thu_1_va_2.md](03_de_thi_thu_1_va_2.md) | Hai đề thi thử tổng hợp (Mock 1 & Mock 2) |
| 04 | [04_dap_an_script_listening_bai_mau.md](04_dap_an_script_listening_bai_mau.md) | Đáp án, script Listening và bài mẫu cho Mock 1 & Mock 2 |
| 05 | [05_luyen_bo_sung_speaking.md](05_luyen_bo_sung_speaking.md) | 10 chủ đề P1, 8 tranh P2, 6 cặp tranh P3, 8 bộ P4 kèm bài mẫu Speaking |
| 06 | [06_luyen_bo_sung_writing.md](06_luyen_bo_sung_writing.md) | 10 bộ P1, 12 đề P2, 10 bộ P3, 8 tình huống P4, ngân hàng cụm từ & 15 lỗi hay gặp |
| 07 | [07_luyen_bo_sung_listening.md](07_luyen_bo_sung_listening.md) | 30 đoạn P1 (5 nhóm), 6 bộ P2, 6 hội thoại P3, 6 bài nói P4 kèm script & đáp án |
| 08 | [08_luyen_bo_sung_reading.md](08_luyen_bo_sung_reading.md) | 25 câu P1, 8 bài sắp xếp P2, 4 bộ ý kiến P3, 3 bài ghép tiêu đề P4 |
| 09 | [09_luyen_bo_sung_grammar_vocabulary.md](09_luyen_bo_sung_grammar_vocabulary.md) | Luyện bổ sung Grammar & Vocabulary theo dạng đề |
| 10 | [10_grammar_key_12_thi_5_de_tong_hop.md](10_grammar_key_12_thi_5_de_tong_hop.md) | Quy trình 30 giây, bảng key 17 chuyên đề ngữ pháp, 12 thì và 5 đề tổng hợp |
| 11 | [11_cau_chu_dong_bi_dong_12_dang_bai_3_de.md](11_cau_chu_dong_bi_dong_12_dang_bai_3_de.md) | Lý thuyết Chủ động–Bị động, 9 dạng đặc biệt, 12 dạng bài và 3 đề ôn |
| 12 | [12_tu_vung_12_topic_reading_vocab.md](12_tu_vung_12_topic_reading_vocab.md) | Từ vựng theo 12 chủ đề cốt lõi, bảng Paraphrase Reading và từ chỉ ý kiến P3 |
| 13 | [13_bai_tap_tu_vung_theo_dang_3_de.md](13_bai_tap_tu_vung_theo_dang_3_de.md) | 7 dạng bài tập từ vựng (đồng nghĩa, định nghĩa, ngữ cảnh, collocation...) và 3 đề thử |
| 14 | [14_tu_vung_can_thiet_cho_aptis.md](14_tu_vung_can_thiet_cho_aptis.md) | Danh mục từ vựng thiết yếu A2–B2 cho Aptis |
| 15 | [15_writing_speaking_full_homework.md](15_writing_speaking_full_homework.md) | Bài tập về nhà Writing & Speaking (Sport/Business/Walking/Outdoor/Nature Clubs) |
| 16 | [16_de_thi_mau_writing_speaking.md](16_de_thi_mau_writing_speaking.md) | Tuyển tập đề mẫu Writing & Speaking |
| 17–18 | `17_grammar_GR2_responses.csv`, `18_grammar_GR4_responses.csv` | Dữ liệu xuất từ bộ form luyện Grammar |

## Đồng bộ lên nền tảng Web
Toàn bộ phương pháp, lý thuyết, khung sườn, 12 chủ đề từ vựng và ngân hàng đề luyện theo từng dạng/kỹ năng đã được chuẩn hóa và nạp vào cơ sở dữ liệu thông qua Flyway migration:
- [V3__curated_aptis_content.sql](../../backend/src/main/resources/db/migration/V3__curated_aptis_content.sql)
