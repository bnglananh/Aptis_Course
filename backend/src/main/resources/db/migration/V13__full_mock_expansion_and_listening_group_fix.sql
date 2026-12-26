-- =============================================================================
-- V13: Listening Group 305 Fix + 15 Fresh Core Questions + 6 New Full Mock Exams
--   Total Full Mock Exams after V13: 9 (3 Core · 3 Reading · 3 Listening)
-- =============================================================================

-- 1. Create Listening question_group 305 for LS-P1-DRILL-02 questions (383..388)
INSERT INTO question_groups (id, skill, part_number, title, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES
(305, 'LISTENING', 1, 'Listening Part 1: Giá tiền, Tính nhẩm & Chỉ đường',
 'Q1: A single bus ticket is £7.50, while a return ticket is £12.
Q2: Two T-shirts at £9 each plus one cap at £6 comes to £24 in total.
Q3: One night at the guesthouse is £80, and breakfast is £10 extra, making £90 altogether.
Q4: Walk down High Street and turn left at the second set of traffic lights.
Q5: The pharmacy is right next to the post office, opposite the bank.
Q6: The annual conference will take place in the main auditorium on the second floor.',
 2, 'B1', 'PUBLISHED', 'Internal study material');

UPDATE questions SET group_id = 305 WHERE id BETWEEN 383 AND 388;

-- 2. Add 15 fresh Grammar & Vocabulary MCQs (651..665) for Core Full Mocks 02 & 03
INSERT INTO questions (id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES
-- 10 Grammar MCQs (651..660)
(651, 'GRAMMAR_VOCAB', 1, 'MCQ', 'She has been working at the hospital ______ five years.', 'B1', 'work', 'PUBLISHED'),
(652, 'GRAMMAR_VOCAB', 1, 'MCQ', 'If I ______ you, I would book the train ticket early.', 'B1', 'travel', 'PUBLISHED'),
(653, 'GRAMMAR_VOCAB', 1, 'MCQ', 'The new sports centre ______ last September by the mayor.', 'B1', 'community', 'PUBLISHED'),
(654, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Despite ______ very tired, he finished his presentation slides.', 'B2', 'education', 'PUBLISHED'),
(655, 'GRAMMAR_VOCAB', 1, 'MCQ', 'You had better ______ an umbrella; the sky looks very dark.', 'B2', 'environment', 'PUBLISHED'),
(656, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Not only ______ English well, but she also speaks Japanese.', 'B2', 'education', 'PUBLISHED'),
(657, 'GRAMMAR_VOCAB', 1, 'MCQ', 'I am really looking forward to ______ my grandparents next week.', 'B1', 'family', 'PUBLISHED'),
(658, 'GRAMMAR_VOCAB', 1, 'MCQ', 'There are ______ students in the library today than yesterday.', 'B1', 'education', 'PUBLISHED'),
(659, 'GRAMMAR_VOCAB', 1, 'MCQ', 'He asked me where I ______ the previous weekend.', 'B2', 'travel', 'PUBLISHED'),
(660, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Neither the manager nor the employees ______ happy with the delay.', 'B2', 'work', 'PUBLISHED'),
-- 5 Vocabulary MCQs (661..665)
(661, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''convenient'':', 'B1', 'housing', 'PUBLISHED'),
(662, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''reliable'':', 'B2', 'work', 'PUBLISHED'),
(663, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Định nghĩa] Money paid regularly to use a house or flat that belongs to someone else:', 'B1', 'housing', 'PUBLISHED'),
(664, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Collocation] Many university students ______ part-time jobs to cover living costs.', 'B1', 'work', 'PUBLISHED'),
(665, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Ngữ cảnh] We should ______ down on single-use plastics to protect marine life.', 'B2', 'environment', 'PUBLISHED');

INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES
(651, 'A', 'since', 1), (651, 'B', 'for', 2), (651, 'C', 'during', 3),
(652, 'A', 'am', 1), (652, 'B', 'will be', 2), (652, 'C', 'were', 3),
(653, 'A', 'was opened', 1), (653, 'B', 'opened', 2), (653, 'C', 'is opening', 3),
(654, 'A', 'being', 1), (654, 'B', 'be', 2), (654, 'C', 'he was', 3),
(655, 'A', 'to take', 1), (655, 'B', 'taking', 2), (655, 'C', 'take', 3),
(656, 'A', 'she speaks', 1), (656, 'B', 'does she speak', 2), (656, 'C', 'is she speaking', 3),
(657, 'A', 'visit', 1), (657, 'B', 'visiting', 2), (657, 'C', 'visited', 3),
(658, 'A', 'fewer', 1), (658, 'B', 'less', 2), (658, 'C', 'little', 3),
(659, 'A', 'went', 1), (659, 'B', 'have gone', 2), (659, 'C', 'had gone', 3),
(660, 'A', 'was', 1), (660, 'B', 'were', 2), (660, 'C', 'is', 3),
(661, 'A', 'practical and easy', 1), (661, 'B', 'extremely expensive', 2), (661, 'C', 'very crowded', 3),
(662, 'A', 'impatient', 1), (662, 'B', 'dependable', 2), (662, 'C', 'temporary', 3),
(663, 'A', 'salary', 1), (663, 'B', 'deposit', 2), (663, 'C', 'rent', 3),
(664, 'A', 'take on', 1), (664, 'B', 'turn off', 2), (664, 'C', 'give away', 3),
(665, 'A', 'cut', 1), (665, 'B', 'put', 2), (665, 'C', 'break', 3);

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(651, '{"optionKey":"B"}', FALSE),
(652, '{"optionKey":"C"}', FALSE),
(653, '{"optionKey":"A"}', FALSE),
(654, '{"optionKey":"A"}', FALSE),
(655, '{"optionKey":"C"}', FALSE),
(656, '{"optionKey":"B"}', FALSE),
(657, '{"optionKey":"B"}', FALSE),
(658, '{"optionKey":"A"}', FALSE),
(659, '{"optionKey":"C"}', FALSE),
(660, '{"optionKey":"B"}', FALSE),
(661, '{"optionKey":"A"}', FALSE),
(662, '{"optionKey":"B"}', FALSE),
(663, '{"optionKey":"C"}', FALSE),
(664, '{"optionKey":"A"}', FALSE),
(665, '{"optionKey":"A"}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(651, 'for + khoảng thời gian (for five years). since + mốc thời gian.'),
(652, 'Câu điều kiện loại 2 giả định không có thật ở hiện tại: If I were you, I would + V.'),
(653, 'Câu bị động quá khứ đơn (last September + by the mayor): was opened.'),
(654, 'Despite + V-ing / Noun phrase (Despite being very tired).'),
(655, 'Cấu trúc khuyên nhủ: had better + V nguyên mẫu không to (had better take).'),
(656, 'Đảo ngữ với Not only đứng đầu câu: Not only + trợ động từ + S + V (does she speak).'),
(657, 'look forward to + V-ing (mong đợi làm gì).'),
(658, 'fewer + danh từ đếm được số nhiều (fewer students); less dùng với danh từ không đếm được.'),
(659, 'Câu tường thuật lùi thì từ quá khứ đơn sang quá khứ hoàn thành (had gone).'),
(660, 'Neither A nor B chia động từ theo chủ ngữ gần nhất (employees → số nhiều → were).'),
(661, 'convenient = practical and easy to use (thuận tiện).'),
(662, 'reliable = dependable (đáng tin cậy).'),
(663, 'rent = tiền thuê nhà/phòng trả định kỳ.'),
(664, 'take on a part-time job = nhận làm công việc bán thời gian.'),
(665, 'cut down on = cắt giảm (nhựa dùng một lần).');

-- 3. Register 6 NEW Full Mock Exams (IDs 260..265) -> Total 9 Full Mocks!
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES
(260, 'MOCK-CORE-02', 'Đề thi thử trọn bộ Core #02: Grammar & Vocabulary (50 câu · 25 phút)',
 'Đề thi thử Core số 02 chuẩn 25 phút: 25 câu Grammar (bị động, đảo ngữ, tường thuật, điều kiện) + 25 câu Vocabulary (đồng nghĩa, định nghĩa, collocation).',
 'GRAMMAR_VOCAB', 'FULL_MOCK', 'B2', 25, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED'),

(261, 'MOCK-CORE-03', 'Đề thi thử trọn bộ Core #03: Grammar & Vocabulary (50 câu · 25 phút)',
 'Đề thi thử Core số 03 tổng hợp toàn diện B1–B2: 25 câu Grammar bẫy thi + 25 câu Vocabulary 12 chủ đề trong 25 phút.',
 'GRAMMAR_VOCAB', 'FULL_MOCK', 'B1', 25, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED'),

(262, 'MOCK-READING-02', 'Đề thi thử trọn bộ Reading #02 (Đủ 4 Part · 35 phút)',
 'Đề thi thử Reading số 02 chuẩn 35 phút: Part 1 (CLB nhiếp ảnh) → Part 2 (Cộng đồng & Du lịch) → Part 3 (Online Learning B2) → Part 4 (Sức khỏe cộng đồng B2).',
 'READING', 'FULL_MOCK', 'B2', 35, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED'),

(263, 'MOCK-READING-03', 'Đề thi thử trọn bộ Reading #03 (Đủ 4 Part · 35 phút)',
 'Đề thi thử Reading số 03 chuẩn 35 phút: Part 1 (Bảo trì khách sạn B2) → Part 2 (Đời sống & Công việc) → Part 3 (Môi trường & Đời sống) → Part 4 (Công nghệ & Remote Work).',
 'READING', 'FULL_MOCK', 'B2', 35, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED'),

(264, 'MOCK-LISTENING-02', 'Đề thi thử trọn bộ Listening #02 (Đủ 4 Part · 40 phút)',
 'Đề thi thử Listening số 02 có audio giọng Anh-Anh chuẩn: Part 1 (Số liệu & Giá tiền) → Part 2 (Thói quen mua sắm) → Part 3 (Hội thoại Weekend Plans) → Part 4 (Lecture & Local News).',
 'LISTENING', 'FULL_MOCK', 'B2', 40, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED'),

(265, 'MOCK-LISTENING-03', 'Đề thi thử trọn bộ Listening #03 (Đủ 4 Part · 40 phút)',
 'Đề thi thử Listening số 03 có audio giọng Anh-Anh chuẩn: Part 1 (Chỉ đường & Tính nhẩm) → Part 2 (4 người nói Sở thích) → Part 3 (Hội thoại Holiday & Studying) → Part 4 (Tour Guide & Voicemail).',
 'LISTENING', 'FULL_MOCK', 'B1', 40, TRUE, 'Thi thử trọn bộ · Chuẩn thời lượng', 'PUBLISHED');

INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES
(260, 260, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(261, 261, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(262, 262, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(263, 263, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(264, 264, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(265, 265, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);

-- Sections for MOCK-CORE-02 (IDs 260, 261)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(260, 260, 1, 'Part 1: Grammar (25 câu · 3 lựa chọn)', 'Chọn 1 đáp án đúng nhất cho từng câu ngữ pháp.', 12, TRUE, 1),
(261, 260, 2, 'Part 2: Vocabulary (25 câu · 5 dạng bài)', 'Làm 25 câu từ vựng đồng nghĩa, định nghĩa, ngữ cảnh và collocation.', 13, TRUE, 2);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
-- 25 Grammar (fresh 651..660 + 216..230)
(260, 651, 1, 1),  (260, 652, 1, 2),  (260, 653, 1, 3),  (260, 654, 1, 4),  (260, 655, 1, 5),
(260, 656, 1, 6),  (260, 657, 1, 7),  (260, 658, 1, 8),  (260, 659, 1, 9),  (260, 660, 1, 10),
(260, 216, 1, 11), (260, 217, 1, 12), (260, 218, 1, 13), (260, 219, 1, 14), (260, 220, 1, 15),
(260, 221, 1, 16), (260, 222, 1, 17), (260, 223, 1, 18), (260, 224, 1, 19), (260, 225, 1, 20),
(260, 226, 1, 21), (260, 227, 1, 22), (260, 228, 1, 23), (260, 229, 1, 24), (260, 230, 1, 25),
-- 25 Vocab (fresh 661..665 + 551..560 + 231..240)
(261, 661, 1, 1),  (261, 662, 1, 2),  (261, 663, 1, 3),  (261, 664, 1, 4),  (261, 665, 1, 5),
(261, 551, 1, 6),  (261, 552, 1, 7),  (261, 553, 1, 8),  (261, 554, 1, 9),  (261, 555, 1, 10),
(261, 556, 1, 11), (261, 557, 1, 12), (261, 558, 1, 13), (261, 559, 1, 14), (261, 560, 1, 15),
(261, 231, 1, 16), (261, 232, 1, 17), (261, 233, 1, 18), (261, 234, 1, 19), (261, 235, 1, 20),
(261, 236, 1, 21), (261, 237, 1, 22), (261, 238, 1, 23), (261, 239, 1, 24), (261, 240, 1, 25);

-- Sections for MOCK-CORE-03 (IDs 262, 263)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(262, 261, 1, 'Part 1: Grammar (25 câu · 3 lựa chọn)', 'Chọn 1 đáp án đúng nhất cho từng câu ngữ pháp.', 12, TRUE, 1),
(263, 261, 2, 'Part 2: Vocabulary (25 câu · 5 dạng bài)', 'Làm 25 câu từ vựng đồng nghĩa, định nghĩa, ngữ cảnh và collocation.', 13, TRUE, 2);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(262, 1,   1, 1),  (262, 2,   1, 2),  (262, 3,   1, 3),  (262, 201, 1, 4),  (262, 204, 1, 5),
(262, 206, 1, 6),  (262, 208, 1, 7),  (262, 210, 1, 8),  (262, 212, 1, 9),  (262, 214, 1, 10),
(262, 221, 1, 11), (262, 223, 1, 12), (262, 226, 1, 13), (262, 228, 1, 14), (262, 230, 1, 15),
(262, 651, 1, 16), (262, 652, 1, 17), (262, 653, 1, 18), (262, 654, 1, 19), (262, 655, 1, 20),
(262, 656, 1, 21), (262, 657, 1, 22), (262, 658, 1, 23), (262, 659, 1, 24), (262, 660, 1, 25),
(263, 4,   1, 1),  (263, 5,   1, 2),  (263, 6,   1, 3),  (263, 235, 1, 4),  (263, 236, 1, 5),
(263, 237, 1, 6),  (263, 238, 1, 7),  (263, 239, 1, 8),  (263, 240, 1, 9),  (263, 241, 1, 10),
(263, 242, 1, 11), (263, 551, 1, 12), (263, 552, 1, 13), (263, 553, 1, 14), (263, 554, 1, 15),
(263, 555, 1, 16), (263, 556, 1, 17), (263, 557, 1, 18), (263, 558, 1, 19), (263, 559, 1, 20),
(263, 661, 1, 21), (263, 662, 1, 22), (263, 663, 1, 23), (263, 664, 1, 24), (263, 665, 1, 25);

-- Sections for MOCK-READING-02 (IDs 264..267)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(264, 262, 1, 'Part 1: Sentence Comprehension (5 câu)', 'Chọn từ đúng ngữ cảnh và collocation cho từng chỗ trống.', 5, TRUE, 1),
(265, 262, 2, 'Part 2: Text Cohesion (2 đoạn sắp xếp 5 câu)', 'Sắp xếp 5 câu A–E theo mạch liên kết sau câu đầu cố định.', 8, TRUE, 2),
(266, 262, 3, 'Part 3: Opinion Matching (4 người · 7 ý kiến)', 'Ghép 7 câu hỏi với đúng người A–D dựa trên paraphrase.', 9, TRUE, 3),
(267, 262, 4, 'Part 4: Long Text Headings (7 đoạn · tiêu đề thừa)', 'Ghép tiêu đề khái quát ý chính từng đoạn.', 13, TRUE, 4);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(264, 501, 1, 1), (264, 502, 1, 2), (264, 503, 1, 3), (264, 504, 1, 4), (264, 505, 1, 5),
(265, 523, 1, 1), (265, 524, 1, 2),
(266, 526, 1, 1),
(267, 530, 1, 1);

-- Sections for MOCK-READING-03 (IDs 268..271)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(268, 263, 1, 'Part 1: Sentence Comprehension (5 câu)', 'Chọn từ đúng ngữ cảnh trong thông báo khách sạn.', 5, TRUE, 1),
(269, 263, 2, 'Part 2: Text Cohesion (2 đoạn sắp xếp 5 câu)', 'Sắp xếp 5 câu A–E theo mạch liên kết.', 8, TRUE, 2),
(270, 263, 3, 'Part 3: Opinion Matching (4 người · 7 ý kiến)', 'Ghép 7 câu hỏi với đúng người A–D.', 9, TRUE, 3),
(271, 263, 4, 'Part 4: Long Text Headings (7 đoạn · tiêu đề thừa)', 'Ghép tiêu đề cho 7 đoạn văn về Công nghệ & Làm việc từ xa.', 13, TRUE, 4);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(268, 516, 1, 1), (268, 517, 1, 2), (268, 518, 1, 3), (268, 519, 1, 4), (268, 520, 1, 5),
(269, 380, 1, 1), (269, 381, 1, 2),
(270, 527, 1, 1),
(271, 531, 1, 1);

-- Sections for MOCK-LISTENING-02 (IDs 272..275)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(272, 264, 1, 'Part 1: Information Recognition (13 câu)', 'Nghe tối đa 2 lượt ở chế độ Thi thử, chú ý số liệu và bẫy đổi ý.', 18, TRUE, 1),
(273, 264, 2, 'Part 2: Information Matching (Shopping Habits)', 'Ghép 4 người nói với đúng thói quen mua sắm.', 6, TRUE, 2),
(274, 264, 3, 'Part 3: Opinion Matching (Weekend Plans)', 'Xác định quan điểm của Man, Woman hay Both.', 8, TRUE, 3),
(275, 264, 4, 'Part 4: Inference — Lecture & Local News (4 câu)', 'Nghe bài nói dài suy luận ý chính và thái độ.', 8, TRUE, 4);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(272, 261, 1, 1),  (272, 262, 1, 2),  (272, 263, 1, 3),  (272, 264, 1, 4),  (272, 265, 1, 5),
(272, 266, 1, 6),  (272, 267, 1, 7),  (272, 268, 1, 8),  (272, 269, 1, 9),  (272, 270, 1, 10),
(272, 383, 1, 11), (272, 385, 1, 12), (272, 386, 1, 13),
(273, 272, 1, 1),
(274, 273, 1, 1),  (274, 274, 1, 2),  (274, 275, 1, 3),  (274, 276, 1, 4),
(275, 285, 1, 1),  (275, 286, 1, 2),  (275, 287, 1, 3),  (275, 288, 1, 4);

-- Sections for MOCK-LISTENING-03 (IDs 276..279)
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(276, 265, 1, 'Part 1: Information Recognition (13 câu)', 'Nghe tối đa 2 lượt ở chế độ Thi thử, chú ý chỉ đường và tính nhẩm.', 18, TRUE, 1),
(277, 265, 2, 'Part 2: Information Matching (Hobbies)', 'Ghép 4 người nói với đúng sở thích.', 6, TRUE, 2),
(278, 265, 3, 'Part 3: Opinion Matching (Holiday Plans)', 'Xác định quan điểm của Man, Woman hay Both.', 8, TRUE, 3),
(279, 265, 4, 'Part 4: Inference — Tour Guide & Voicemail (4 câu)', 'Nghe bài nói dài nắm ý chính và lời khuyên.', 8, TRUE, 4);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(276, 383, 1, 1),  (276, 384, 1, 2),  (276, 385, 1, 3),  (276, 386, 1, 4),  (276, 387, 1, 5),
(276, 388, 1, 6),  (276, 11,  1, 7),  (276, 12,  1, 8),  (276, 261, 1, 9),  (276, 263, 1, 10),
(276, 265, 1, 11), (276, 267, 1, 12), (276, 270, 1, 13),
(277, 271, 1, 1),
(278, 393, 1, 1),  (278, 394, 1, 2),  (278, 395, 1, 3),  (278, 396, 1, 4),
(279, 281, 1, 1),  (279, 282, 1, 2),  (279, 283, 1, 3),  (279, 284, 1, 4);

ALTER TABLE question_groups ALTER COLUMN id RESTART WITH 550;
ALTER TABLE questions ALTER COLUMN id RESTART WITH 750;
ALTER TABLE exams ALTER COLUMN id RESTART WITH 450;
ALTER TABLE exam_versions ALTER COLUMN id RESTART WITH 450;
ALTER TABLE exam_sections ALTER COLUMN id RESTART WITH 450;
