-- =====================================================================
-- V11: Aptis ESOL General Format Alignment & 3 Official-Structure Full Mock Exams
--   1. Standardize Writing Part 1–4 word limits to Aptis ESOL General spec:
--        Part 1: 5–25 (5 questions x 1–5 words)
--        Part 2: 20–30
--        Part 3: 90–120 (3 chat replies x 30–40 words)
--        Part 4: 170–200 (Informal ~50 words + Formal 120–150 words)
--   2. Add 10 high-frequency Aptis Vocabulary questions (IDs 551..560)
--      so Core Full Mock has exact 50 questions (25 Grammar + 25 Vocabulary) in 25 minutes.
--   3. Create 3 Full Mock Exams (exam_kind = 'FULL_MOCK', verified_format = TRUE):
--        - MOCK-CORE-01      (ID 250): Core Grammar & Vocabulary (50 Qs · 25 min)
--        - MOCK-READING-01   (ID 251): Reading Parts 1–4 (35 min)
--        - MOCK-LISTENING-01 (ID 252): Listening Parts 1–4 (40 min · max 2 plays)
-- =====================================================================

-- 1. Align Writing word limits across all 26 Writing tasks
UPDATE questions SET word_limit_min = 5,   word_limit_max = 25  WHERE skill = 'WRITING' AND part_number = 1;
UPDATE questions SET word_limit_min = 20,  word_limit_max = 30  WHERE skill = 'WRITING' AND part_number = 2;
UPDATE questions SET word_limit_min = 90,  word_limit_max = 120 WHERE skill = 'WRITING' AND part_number = 3;
UPDATE questions SET word_limit_min = 170, word_limit_max = 200 WHERE skill = 'WRITING' AND part_number = 4;

-- 2. Add 10 Aptis Vocabulary MCQs (IDs 551..560) covering Synonym, Definition, Context & Collocation
INSERT INTO questions (id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES
(551, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''compulsory'':', 'B2', 'education', 'PUBLISHED'),
(552, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''commute'':', 'B1', 'work', 'PUBLISHED'),
(553, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''affordable'':', 'B1', 'shopping', 'PUBLISHED'),
(554, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Định nghĩa] A planned route or list of places to visit during a trip:', 'B2', 'travel', 'PUBLISHED'),
(555, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Định nghĩa] Energy from natural sources that are constantly replaced (e.g. solar, wind):', 'B2', 'environment', 'PUBLISHED'),
(556, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Định nghĩa] A person who regularly gives time to help others without being paid:', 'B1', 'community', 'PUBLISHED'),
(557, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Ngữ cảnh] Many young graduates struggle to ______ a healthy work-life balance.', 'B2', 'work', 'PUBLISHED'),
(558, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Ngữ cảnh] You should keep the ______ in case you want to return the jacket.', 'B1', 'shopping', 'PUBLISHED'),
(559, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Collocation] Regular exercise can significantly ______ the risk of heart disease.', 'B2', 'health', 'PUBLISHED'),
(560, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Collocation] We need to ______ a decision about the venue before Friday.', 'B1', 'work', 'PUBLISHED');

INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES
(551, 'A', 'optional', 1), (551, 'B', 'mandatory', 2), (551, 'C', 'temporary', 3),
(552, 'A', 'travel regularly to work', 1), (552, 'B', 'retire early from work', 2), (552, 'C', 'change career', 3),
(553, 'A', 'out of stock', 1), (553, 'B', 'badly damaged', 2), (553, 'C', 'reasonably priced', 3),
(554, 'A', 'receipt', 1), (554, 'B', 'itinerary', 2), (554, 'C', 'luggage', 3),
(555, 'A', 'renewable energy', 1), (555, 'B', 'fossil fuel', 2), (555, 'C', 'carbon footprint', 3),
(556, 'A', 'tenant', 1), (556, 'B', 'customer', 2), (556, 'C', 'volunteer', 3),
(557, 'A', 'delay', 1), (557, 'B', 'maintain', 2), (557, 'C', 'cancel', 3),
(558, 'A', 'receipt', 1), (558, 'B', 'recipe', 2), (558, 'C', 'prescription', 3),
(559, 'A', 'invent', 1), (559, 'B', 'borrow', 2), (559, 'C', 'reduce', 3),
(560, 'A', 'do', 1), (560, 'B', 'make', 2), (560, 'C', 'say', 3);

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(551, '{"optionKey":"B"}', FALSE),
(552, '{"optionKey":"A"}', FALSE),
(553, '{"optionKey":"C"}', FALSE),
(554, '{"optionKey":"B"}', FALSE),
(555, '{"optionKey":"A"}', FALSE),
(556, '{"optionKey":"C"}', FALSE),
(557, '{"optionKey":"B"}', FALSE),
(558, '{"optionKey":"A"}', FALSE),
(559, '{"optionKey":"C"}', FALSE),
(560, '{"optionKey":"B"}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(551, 'compulsory = mandatory (bắt buộc). optional = tự chọn, temporary = tạm thời.'),
(552, 'commute = đi lại hằng ngày giữa nhà và nơi làm việc/trường học.'),
(553, 'affordable = reasonably priced (giá cả phải chăng, hợp túi tiền).'),
(554, 'itinerary = lịch trình chi tiết các điểm đến trong chuyến đi.'),
(555, 'renewable energy = năng lượng tái tạo (mặt trời, gió, thủy điện).'),
(556, 'volunteer = tình nguyện viên (làm việc vì cộng đồng không nhận lương).'),
(557, 'Collocation chuẩn: maintain a work-life balance (duy trì cân bằng công việc – cuộc sống).'),
(558, 'keep the receipt = giữ hóa đơn để đổi/trả hàng. recipe = công thức nấu ăn.'),
(559, 'Collocation chuẩn: reduce the risk of + bệnh/rủi ro (giảm nguy cơ).'),
(560, 'Collocation chuẩn: make a decision (đưa ra quyết định), không dùng do a decision.');

-- 3. Create 3 Full Mock Exams matching official Aptis ESOL General timing & part structure
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES
(250, 'MOCK-CORE-01', 'Đề thi thử trọn bộ Core: Grammar & Vocabulary (50 câu · 25 phút)',
 'Cấu trúc chuẩn Aptis ESOL General Core: 25 câu Grammar (trắc nghiệm 3 đáp án) + 25 câu Vocabulary (đồng nghĩa, định nghĩa, ngữ cảnh, collocation) trong 25 phút.',
 'GRAMMAR_VOCAB', 'FULL_MOCK', 'B1', 25, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED'),

(251, 'MOCK-READING-01', 'Đề thi thử trọn bộ Reading (Đủ 4 Part · 35 phút)',
 'Cấu trúc chuẩn Aptis ESOL General Reading: Part 1 (5 câu chọn từ ngữ cảnh) → Part 2 (2 đoạn sắp xếp 5 câu) → Part 3 (ghép 7 ý kiến 4 người) → Part 4 (ghép tiêu đề 7/8 đoạn) trong 35 phút.',
 'READING', 'FULL_MOCK', 'B2', 35, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED'),

(252, 'MOCK-LISTENING-01', 'Đề thi thử trọn bộ Listening (Đủ 4 Part · 40 phút)',
 'Cấu trúc chuẩn Aptis ESOL General Listening: Part 1 (13 câu nhận diện thông tin) → Part 2 (ghép 4 người nói) → Part 3 (hội thoại Man/Woman/Both) → Part 4 (2 bài nói dài suy luận) · tối đa 2 lượt nghe ở chế độ Thi thử.',
 'LISTENING', 'FULL_MOCK', 'B2', 40, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED');

INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES
(250, 250, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(251, 251, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(252, 252, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);

-- Sections for MOCK-CORE-01 (25 min: Grammar 25 Qs + Vocabulary 25 Qs)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(250, 250, 1, 'Part 1: Grammar (25 câu · 3 lựa chọn)', 'Chọn 1 đáp án đúng nhất hoàn thành câu (thì động từ, bị động, điều kiện, giới từ, lượng từ).', 12, TRUE, 1),
(251, 250, 2, 'Part 2: Vocabulary (25 câu · 5 dạng bài)', 'Làm các câu đồng nghĩa, định nghĩa, từ trong ngữ cảnh và collocation theo chuẩn Aptis Core.', 13, TRUE, 2);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
-- 25 Grammar questions
(250, 201, 1, 1),  (250, 202, 1, 2),  (250, 203, 1, 3),  (250, 204, 1, 4),  (250, 205, 1, 5),
(250, 206, 1, 6),  (250, 207, 1, 7),  (250, 208, 1, 8),  (250, 209, 1, 9),  (250, 210, 1, 10),
(250, 211, 1, 11), (250, 212, 1, 12), (250, 213, 1, 13), (250, 214, 1, 14), (250, 215, 1, 15),
(250, 216, 1, 16), (250, 217, 1, 17), (250, 218, 1, 18), (250, 219, 1, 19), (250, 220, 1, 20),
(250, 221, 1, 21), (250, 222, 1, 22), (250, 223, 1, 23), (250, 224, 1, 24), (250, 225, 1, 25),
-- 25 Vocabulary questions (15 existing + 10 new)
(251, 4,   1, 1),  (251, 5,   1, 2),  (251, 6,   1, 3),  (251, 231, 1, 4),  (251, 232, 1, 5),
(251, 233, 1, 6),  (251, 234, 1, 7),  (251, 235, 1, 8),  (251, 236, 1, 9),  (251, 237, 1, 10),
(251, 238, 1, 11), (251, 239, 1, 12), (251, 240, 1, 13), (251, 241, 1, 14), (251, 242, 1, 15),
(251, 551, 1, 16), (251, 552, 1, 17), (251, 553, 1, 18), (251, 554, 1, 19), (251, 555, 1, 20),
(251, 556, 1, 21), (251, 557, 1, 22), (251, 558, 1, 23), (251, 559, 1, 24), (251, 560, 1, 25);

-- Sections for MOCK-READING-01 (35 min: Parts 1–4)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(252, 251, 1, 'Part 1: Sentence Comprehension (5 câu chọn từ)', 'Đọc đoạn email ngắn và chọn từ phù hợp nhất cho từng chỗ trống.', 5, TRUE, 1),
(253, 251, 2, 'Part 2: Text Cohesion (2 đoạn sắp xếp 5 câu)', 'Sắp xếp 5 câu A–E theo mạch liên kết sau câu đầu cố định.', 8, TRUE, 2),
(254, 251, 3, 'Part 3: Opinion Matching (4 người · 7 ý kiến)', 'Ghép 7 câu hỏi với đúng người A–D dựa theo paraphrase.', 9, TRUE, 3),
(255, 251, 4, 'Part 4: Long Text Headings (7 đoạn · tiêu đề thừa)', 'Ghép tiêu đề khái quát ý chính từng đoạn, loại trừ tiêu đề nhiễu.', 13, TRUE, 4);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(252, 511, 1, 1), (252, 512, 1, 2), (252, 513, 1, 3), (252, 514, 1, 4), (252, 515, 1, 5),
(253, 521, 1, 1), (253, 522, 1, 2),
(254, 525, 1, 1),
(255, 529, 1, 1);

-- Sections for MOCK-LISTENING-01 (40 min: Parts 1–4)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(256, 252, 1, 'Part 1: Information Recognition (13 câu)', 'Nghe các đoạn ngắn (tối đa 2 lượt ở chế độ Thi thử), chú ý bẫy đổi ý và số liệu.', 18, TRUE, 1),
(257, 252, 2, 'Part 2: Information Matching (4 người nói)', 'Ghép 4 người nói với đúng ý chính trong 6 lựa chọn.', 6, TRUE, 2),
(258, 252, 3, 'Part 3: Opinion Matching (Man / Woman / Both)', 'Xác định quan điểm của người đàn ông, phụ nữ hay cả hai cùng đồng tình.', 8, TRUE, 3),
(259, 252, 4, 'Part 4: Inference — 2 bài nói dài (4 câu)', 'Nghe bài nói dài để suy luận mục đích, thái độ và khuyến nghị của người nói.', 8, TRUE, 4);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(256, 11,  1, 1),  (256, 12,  1, 2),  (256, 261, 1, 3),  (256, 262, 1, 4),  (256, 263, 1, 5),
(256, 264, 1, 6),  (256, 265, 1, 7),  (256, 266, 1, 8),  (256, 267, 1, 9),  (256, 268, 1, 10),
(256, 269, 1, 11), (256, 270, 1, 12), (256, 384, 1, 13),
(257, 271, 1, 1),
(258, 389, 1, 1),  (258, 390, 1, 2),  (258, 391, 1, 3),  (258, 392, 1, 4),
(259, 281, 1, 1),  (259, 282, 1, 2),  (259, 283, 1, 3),  (259, 284, 1, 4);

ALTER TABLE questions ALTER COLUMN id RESTART WITH 650;
ALTER TABLE exams ALTER COLUMN id RESTART WITH 400;
ALTER TABLE exam_versions ALTER COLUMN id RESTART WITH 400;
ALTER TABLE exam_sections ALTER COLUMN id RESTART WITH 400;
