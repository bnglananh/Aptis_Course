# Rubric nội bộ đánh giá Writing & Speaking (Tham khảo luyện tập)

> **Lưu ý quan trọng:** Đây là thang nội bộ **0–4** phục vụ luyện tập, **không phải** thang điểm chính thức của British Council và không quy đổi sang chứng nhận CEFR chính thức.

## 1. Writing Rubric (v1.0)
1. **Task Fulfilment (Hoàn thành yêu cầu đề):** 0–4
   - Trả lời đúng trọng tâm, đủ ý, đúng đối tượng và văn phong (thân mật / trang trọng).
2. **Coherence & Cohesion (Mạch lạc & liên kết):** 0–4
   - Bố cục rõ ràng, dùng từ nối tự nhiên, ý phát triển logic.
3. **Vocabulary (Từ vựng):** 0–4
   - Dùng từ phù hợp ngữ cảnh, đa dạng ở mức B1/B2, ít lặp từ.
4. **Grammar (Ngữ pháp):** 0–4
   - Độ chính xác ngữ pháp, thì, hòa hợp chủ-vị, cấu trúc câu đơn/ghép/phức.

## 2. Speaking Rubric (v1.0 - Chỉ dựa trên Transcript)
1. **Task Relevance (Độ liên quan & đủ ý):** 0–4
2. **Coherence (Mạch lạc trong diễn đạt):** 0–4
3. **Vocabulary (Từ vựng):** 0–4
4. **Grammar (Ngữ pháp):** 0–4

**Giới hạn bắt buộc:** Khi đầu vào chỉ là văn bản phiên âm (transcript), AI **tuyệt đối không** chấm điểm hoặc kết luận về phát âm (pronunciation), ngữ điệu (intonation), hay độ trôi chảy âm thanh (fluency/pace). Trường `limitations` luôn ghi rõ giới hạn này.

## 3. Schema JSON phản hồi AI
```json
{
  "rubric_version": "writing-v1.0",
  "disclaimer": "Nhận xét ước lượng để luyện tập, không phải điểm thi chính thức.",
  "estimated_band_hint": "Có dấu hiệu mức B1 (chưa hiệu chuẩn)",
  "criteria": [
    {
      "criterion": "Task Fulfilment",
      "internal_score": 3,
      "evidence": "Trích nguyên văn câu từ bài làm",
      "explanation_vi": "Giải thích dễ hiểu bằng tiếng Việt",
      "improvement": "Gợi ý cải thiện cụ thể"
    }
  ],
  "corrections": [
    {
      "original": "I go shopping some clothes",
      "suggestion": "I go shopping for clothes",
      "reason": "Dùng 'shop for' khi nói mua một loại hàng hóa."
    }
  ],
  "improved_version_b1": "Phiên bản cải thiện mức B1 giữ nguyên ý gốc",
  "improved_version_b2": "Phiên bản nâng cao mức B2 (tùy chọn)",
  "next_steps": ["Bước ôn tập cụ thể"],
  "limitations": ["Danh sách giới hạn của đánh giá AI"]
}
```
