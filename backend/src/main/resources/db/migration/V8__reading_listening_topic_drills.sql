-- =============================================================================
-- V8: Targeted Reading & Listening Topic Drills (Part-by-Part guided practice)
-- Source: docs/materials/07_luyen_bo_sung_listening.md & 08_luyen_bo_sung_reading.md
-- Adds 4 new focused drills:
--   Exam 220: Reading Part 1 (Thì động từ & Lịch sự - 10 câu)
--   Exam 221: Reading Part 2 (Sắp xếp câu: Lost Wallet, New Laptop, Office Assistant - 3 bài)
--   Exam 222: Listening Part 1 (Giá tiền, Chỉ đường & Địa điểm - 6 câu bẫy số)
--   Exam 223: Listening Part 3 (Hội thoại Job Interview & Holiday - 8 câu Man/Woman/Both)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. READING PART 1 DRILL (Exam 220, Questions 370..379)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES
(370, NULL, 'READING', 1, 'MCQ', 'By the time we got to the cinema, the film ___.', 'B1', 'hobbies', 'PUBLISHED'),
(371, NULL, 'READING', 1, 'MCQ', 'I ___ in this city since 2018.', 'B1', 'housing', 'PUBLISHED'),
(372, NULL, 'READING', 1, 'MCQ', 'Look at the clouds! It ___ rain.', 'B1', 'environment', 'PUBLISHED'),
(373, NULL, 'READING', 1, 'MCQ', 'When I was a child, I ___ to the lake every summer.', 'B1', 'travel', 'PUBLISHED'),
(374, NULL, 'READING', 1, 'MCQ', 'She ___ dinner when I called.', 'B1', 'food', 'PUBLISHED'),
(375, NULL, 'READING', 1, 'MCQ', '___ you mind if I opened the window?', 'B1', 'daily_life', 'PUBLISHED'),
(376, NULL, 'READING', 1, 'MCQ', 'You ___ pay now. You can pay later.', 'B1', 'shopping', 'PUBLISHED'),
(377, NULL, 'READING', 1, 'MCQ', 'I''m afraid I can''t attend. I ___ visit my aunt.', 'B1', 'family', 'PUBLISHED'),
(378, NULL, 'READING', 1, 'MCQ', 'She suggested ___ a taxi.', 'B1', 'travel', 'PUBLISHED'),
(379, NULL, 'READING', 1, 'MCQ', 'Dear Sir, I am writing ___ the job advertised in your newspaper.', 'B1', 'work', 'PUBLISHED');

INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES
(370, 'A', 'had started', 1), (370, 'B', 'started', 2), (370, 'C', 'starts', 3),
(371, 'A', 'live', 1), (371, 'B', 'lived', 2), (371, 'C', 'have lived', 3),
(372, 'A', 'will', 1), (372, 'B', 'is going to', 2), (372, 'C', 'would', 3),
(373, 'A', 'went', 1), (373, 'B', 'go', 2), (373, 'C', 'have gone', 3),
(374, 'A', 'cooked', 1), (374, 'B', 'cooks', 2), (374, 'C', 'was cooking', 3),
(375, 'A', 'Will', 1), (375, 'B', 'Do', 2), (375, 'C', 'Would', 3),
(376, 'A', 'don''t have to', 1), (376, 'B', 'mustn''t', 2), (376, 'C', 'can''t', 3),
(377, 'A', 'will to', 1), (377, 'B', 'have to', 2), (377, 'C', 'must to', 3),
(378, 'A', 'to take', 1), (378, 'B', 'taking', 2), (378, 'C', 'take', 3),
(379, 'A', 'about', 1), (379, 'B', 'for', 2), (379, 'C', 'to', 3);

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(370, '{"optionKey":"A"}', FALSE), (371, '{"optionKey":"C"}', FALSE), (372, '{"optionKey":"B"}', FALSE),
(373, '{"optionKey":"A"}', FALSE), (374, '{"optionKey":"C"}', FALSE), (375, '{"optionKey":"C"}', FALSE),
(376, '{"optionKey":"A"}', FALSE), (377, '{"optionKey":"B"}', FALSE), (378, '{"optionKey":"B"}', FALSE),
(379, '{"optionKey":"A"}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(370, 'By the time + Quá khứ đơn -> mệnh đề chính dùng Quá khứ hoàn thành (had started).'),
(371, 'Since + mốc thời gian 2018 -> Hiện tại hoàn thành (have lived).'),
(372, 'Dự đoán có dấu hiệu rõ ràng trước mắt (Look at the clouds!) -> is going to.'),
(373, 'Thói quen đã kết thúc trong quá khứ (When I was a child) -> Quá khứ đơn (went).'),
(374, 'Hành động đang diễn ra (was cooking) thì hành động khác xen vào (called).'),
(375, 'Cấu trúc xin phép lịch sự: Would you mind if + Quá khứ đơn (opened)?'),
(376, 'Don''t have to = không cần thiết phải trả ngay (phân biệt với mustn''t = cấm).'),
(377, 'Have to + V (bắt buộc/phải làm); không có "will to" hay "must to".'),
(378, 'Sau suggest dùng V-ing: suggested taking a taxi.'),
(379, 'Cụm mở đầu email trang trọng: I am writing about + danh từ (the job).');

-- -----------------------------------------------------------------------------
-- 2. READING PART 2 DRILL (Exam 221, Questions 380..382)
-- -----------------------------------------------------------------------------
INSERT INTO question_groups (id, skill, part_number, title, passage_text, max_plays_exam) VALUES
(301, 'READING', 2, 'Câu mở đầu cố định — Lost Wallet', 'Sentence 1 (fixed): Last week I lost my wallet on the bus.', 2),
(302, 'READING', 2, 'Câu mở đầu cố định — New Laptop', 'Sentence 1 (fixed): Last month I finally bought a new laptop.', 2),
(303, 'READING', 2, 'Câu mở đầu cố định — Office Assistant', 'Sentence 1 (fixed): Our company is looking for a new office assistant.', 2);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(380, 301, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo thứ tự hợp lý sau câu mở đầu ("Last week I lost my wallet on the bus."):',
 '{"items":[{"id":"A","text":"A few hours later, a man called me and said he had found it."},{"id":"B","text":"I felt terrible, because it contained all my cards."},{"id":"C","text":"I rushed to the bus station and reported it to the staff."},{"id":"D","text":"We met at a café, and everything was still inside."},{"id":"E","text":"I thanked him and bought him a coffee."}]}',
 'B1', 'daily_life', 'PUBLISHED'),
(381, 302, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo thứ tự hợp lý sau câu mở đầu ("Last month I finally bought a new laptop."):',
 '{"items":[{"id":"A","text":"At first, I found it difficult to move my files from my old computer."},{"id":"B","text":"My old one was slow and often crashed."},{"id":"C","text":"Now I can work much faster and I am very happy with it."},{"id":"D","text":"Luckily, a colleague showed me an easy way to do it."},{"id":"E","text":"I compared several models online before choosing this one."}]}',
 'B1', 'technology', 'PUBLISHED'),
(382, 303, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo thứ tự hợp lý sau câu mở đầu ("Our company is looking for a new office assistant."):',
 '{"items":[{"id":"A","text":"The job is full-time and the salary depends on experience."},{"id":"B","text":"Applicants should have good computer skills and speak English well."},{"id":"C","text":"The assistant will answer phones and organise meetings."},{"id":"D","text":"If you are interested, send your CV to the manager before 30 March."},{"id":"E","text":"We offer a friendly team and flexible working hours."}]}',
 'B1', 'work', 'PUBLISHED');

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(380, '{"order":["B","C","A","D","E"]}', FALSE),
(381, '{"order":["B","E","A","D","C"]}', FALSE),
(382, '{"order":["C","A","B","E","D"]}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(380, 'Thứ tự: B (cảm thấy tệ vì có thẻ) → C (chạy ra bến báo nhân viên) → A (vài giờ sau có người gọi báo nhặt được) → D (gặp ở quán cà phê, mọi thứ còn nguyên) → E (cảm ơn và mời cà phê).'),
(381, 'Thứ tự: B (máy cũ chậm) → E (so sánh mẫu online trước khi chọn) → A (lúc đầu khó chuyển file) → D (may mắn đồng nghiệp chỉ cách) → C (hiện tại làm việc nhanh hơn và rất hài lòng).'),
(382, 'Thứ tự: C (mô tả công việc chính) → A (toàn thời gian & lương) → B (yêu cầu ứng viên) → E (quyền lợi công ty) → D (lời kêu gọi nộp CV kết bài).');

-- -----------------------------------------------------------------------------
-- 3. LISTENING PART 1 DRILL (Exam 222, Questions 383..388 — Prices & Directions)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(383, NULL, 'LISTENING', 1, 'MCQ', 'How much is a return ticket?', '{"speechText":"A single ticket costs seven pounds fifty, and a return is twelve pounds."}', 'B1', 'travel', 'PUBLISHED'),
(384, NULL, 'LISTENING', 1, 'MCQ', 'What is the total cost of the shopping?', '{"speechText":"I will take two T-shirts at nine pounds each and one hat at six pounds."}', 'B1', 'shopping', 'PUBLISHED'),
(385, NULL, 'LISTENING', 1, 'MCQ', 'How much is one night with breakfast?', '{"speechText":"The room is eighty pounds a night, but breakfast costs an extra ten."}', 'B1', 'travel', 'PUBLISHED'),
(386, NULL, 'LISTENING', 1, 'MCQ', 'Where should you turn left?', '{"speechText":"Go past the traffic lights, then turn left at the church. The station is two hundred metres ahead."}', 'B1', 'housing', 'PUBLISHED'),
(387, NULL, 'LISTENING', 1, 'MCQ', 'Where is the pharmacy?', '{"speechText":"The pharmacy is between the bakery and the bank."}', 'B1', 'housing', 'PUBLISHED'),
(388, NULL, 'LISTENING', 1, 'MCQ', 'Where will the conference be held?', '{"speechText":"The conference will be held at the Grand Hotel on Queen Street, not at the university."}', 'B1', 'work', 'PUBLISHED');

INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES
(383, 'A', '£7.50', 1), (383, 'B', '£12', 2), (383, 'C', '£15', 3),
(384, 'A', '£24', 1), (384, 'B', '£18', 2), (384, 'C', '£30', 3),
(385, 'A', '£90', 1), (385, 'B', '£80', 2), (385, 'C', '£100', 3),
(386, 'A', 'at the traffic lights', 1), (386, 'B', 'at the station', 2), (386, 'C', 'at the church', 3),
(387, 'A', 'between the bakery and the bank', 1), (387, 'B', 'next to the bank only', 2), (387, 'C', 'opposite the bakery', 3),
(388, 'A', 'the university', 1), (388, 'B', 'the Grand Hotel', 2), (388, 'C', 'the town hall', 3);

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(383, '{"optionKey":"B"}', FALSE), (384, '{"optionKey":"A"}', FALSE), (385, '{"optionKey":"A"}', FALSE),
(386, '{"optionKey":"C"}', FALSE), (387, '{"optionKey":"A"}', FALSE), (388, '{"optionKey":"B"}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(383, 'Vé một chiều là £7.50 (bẫy), vé khứ hồi (return) là £12.'),
(384, 'Phép tính nhẩm: 2 áo × £9 = £18, cộng 1 mũ £6 = £24.'),
(385, 'Phòng £80 + bữa sáng thêm £10 = £90.'),
(386, 'Đi qua đèn giao thông (go past), rồi rẽ trái tại nhà thờ (turn left at the church).'),
(387, 'Between the bakery and the bank (giữa tiệm bánh và ngân hàng).'),
(388, 'Đổi địa điểm/loại trừ: tổ chức tại Grand Hotel, không phải ở trường đại học (not at the university).');

-- -----------------------------------------------------------------------------
-- 4. LISTENING PART 3 DRILL (Exam 223, Questions 389..396 — Man / Woman / Both)
-- -----------------------------------------------------------------------------
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_transcript, max_plays_exam) VALUES
(304, 'LISTENING', 3, 'Listening Part 3 — Hội thoại 1 (Job Interview) & Hội thoại 2 (Holiday)',
 'Nghe đoạn hội thoại giữa Man và Woman rồi xác định ai đồng ý với từng nhận định (Man / Woman / Both).',
 'Dialogue 1 (Job Interview) — Woman: How did the interview go? Man: Not bad. The manager was friendly, but they want someone with five years experience. Woman: You have only got three, have you not? Man: Yes. But I said I learn quickly. Woman: That is a strong point. I am sure you will get a second interview. Man: I hope so. I would love the job. The salary is excellent.
Dialogue 2 (Holiday) — Man: Beach or mountains this summer? Woman: Mountains. I need cool air after the heat of the city. Man: I would prefer the beach. I want to swim. Woman: We could do both. Three days in each. Man: That sounds fair. But the travelling will be tiring. Woman: It will, but it will be worth it.',
 2);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(389, 304, 'LISTENING', 3, 'MCQ', '[Hội thoại 1 — Job Interview] The manager was pleasant.', '{"speechText":"Woman: How did the interview go? Man: Not bad. The manager was friendly, but they want someone with five years experience. Woman: You have only got three, have you not? Man: Yes. But I said I learn quickly. Woman: That is a strong point. I am sure you will get a second interview. Man: I hope so. I would love the job. The salary is excellent."}', 'B2', 'work', 'PUBLISHED'),
(390, 304, 'LISTENING', 3, 'MCQ', '[Hội thoại 1 — Job Interview] He may not have enough experience.', '{"speechText":"Woman: How did the interview go? Man: Not bad. The manager was friendly, but they want someone with five years experience. Woman: You have only got three, have you not? Man: Yes. But I said I learn quickly. Woman: That is a strong point. I am sure you will get a second interview. Man: I hope so. I would love the job. The salary is excellent."}', 'B2', 'work', 'PUBLISHED'),
(391, 304, 'LISTENING', 3, 'MCQ', '[Hội thoại 1 — Job Interview] Learning quickly is an advantage.', '{"speechText":"Woman: How did the interview go? Man: Not bad. The manager was friendly, but they want someone with five years experience. Woman: You have only got three, have you not? Man: Yes. But I said I learn quickly. Woman: That is a strong point. I am sure you will get a second interview. Man: I hope so. I would love the job. The salary is excellent."}', 'B2', 'work', 'PUBLISHED'),
(392, 304, 'LISTENING', 3, 'MCQ', '[Hội thoại 1 — Job Interview] The salary is attractive.', '{"speechText":"Woman: How did the interview go? Man: Not bad. The manager was friendly, but they want someone with five years experience. Woman: You have only got three, have you not? Man: Yes. But I said I learn quickly. Woman: That is a strong point. I am sure you will get a second interview. Man: I hope so. I would love the job. The salary is excellent."}', 'B2', 'work', 'PUBLISHED'),
(393, 304, 'LISTENING', 3, 'MCQ', '[Hội thoại 2 — Holiday] He wants to go swimming.', '{"speechText":"Man: Beach or mountains this summer? Woman: Mountains. I need cool air after the heat of the city. Man: I would prefer the beach. I want to swim. Woman: We could do both. Three days in each. Man: That sounds fair. But the travelling will be tiring. Woman: It will, but it will be worth it."}', 'B2', 'travel', 'PUBLISHED'),
(394, 304, 'LISTENING', 3, 'MCQ', '[Hội thoại 2 — Holiday] She wants to escape the heat.', '{"speechText":"Man: Beach or mountains this summer? Woman: Mountains. I need cool air after the heat of the city. Man: I would prefer the beach. I want to swim. Woman: We could do both. Three days in each. Man: That sounds fair. But the travelling will be tiring. Woman: It will, but it will be worth it."}', 'B2', 'travel', 'PUBLISHED'),
(395, 304, 'LISTENING', 3, 'MCQ', '[Hội thoại 2 — Holiday] Visiting both places is a good solution.', '{"speechText":"Man: Beach or mountains this summer? Woman: Mountains. I need cool air after the heat of the city. Man: I would prefer the beach. I want to swim. Woman: We could do both. Three days in each. Man: That sounds fair. But the travelling will be tiring. Woman: It will, but it will be worth it."}', 'B2', 'travel', 'PUBLISHED'),
(396, 304, 'LISTENING', 3, 'MCQ', '[Hội thoại 2 — Holiday] The trip will be tiring.', '{"speechText":"Man: Beach or mountains this summer? Woman: Mountains. I need cool air after the heat of the city. Man: I would prefer the beach. I want to swim. Woman: We could do both. Three days in each. Man: That sounds fair. But the travelling will be tiring. Woman: It will, but it will be worth it."}', 'B2', 'travel', 'PUBLISHED');

INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES
(389, 'A', 'Man', 1), (389, 'B', 'Woman', 2), (389, 'C', 'Both', 3),
(390, 'A', 'Man', 1), (390, 'B', 'Woman', 2), (390, 'C', 'Both', 3),
(391, 'A', 'Man', 1), (391, 'B', 'Woman', 2), (391, 'C', 'Both', 3),
(392, 'A', 'Man', 1), (392, 'B', 'Woman', 2), (392, 'C', 'Both', 3),
(393, 'A', 'Man', 1), (393, 'B', 'Woman', 2), (393, 'C', 'Both', 3),
(394, 'A', 'Man', 1), (394, 'B', 'Woman', 2), (394, 'C', 'Both', 3),
(395, 'A', 'Man', 1), (395, 'B', 'Woman', 2), (395, 'C', 'Both', 3),
(396, 'A', 'Man', 1), (396, 'B', 'Woman', 2), (396, 'C', 'Both', 3);

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(389, '{"optionKey":"A"}', FALSE), (390, '{"optionKey":"C"}', FALSE), (391, '{"optionKey":"B"}', FALSE), (392, '{"optionKey":"A"}', FALSE),
(393, '{"optionKey":"A"}', FALSE), (394, '{"optionKey":"B"}', FALSE), (395, '{"optionKey":"C"}', FALSE), (396, '{"optionKey":"C"}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(389, 'Chỉ người đàn ông nhận xét "The manager was friendly".'),
(390, 'Cả hai đều nhắc tới việc công ty yêu cầu 5 năm trong khi anh ấy mới có 3 năm -> Both.'),
(391, 'Người phụ nữ nhận xét "That is a strong point" -> Woman.'),
(392, 'Người đàn ông nói "The salary is excellent" -> Man.'),
(393, 'Người đàn ông nói "I want to swim" -> Man.'),
(394, 'Người phụ nữ nói "I need cool air after the heat of the city" -> Woman.'),
(395, 'Người phụ nữ đề xuất "We could do both", người đàn ông đồng tình "That sounds fair" -> Both.'),
(396, 'Người đàn ông nói "travelling will be tiring", người phụ nữ đồng ý "It will" -> Both.');

-- -----------------------------------------------------------------------------
-- 5. REGISTER THE 4 NEW TOPIC DRILLS AS EXAMS (IDs 220..223)
-- -----------------------------------------------------------------------------
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES
(220, 'RD-P1-DRILL-02', 'Reading Part 1: Thì động từ, Câu lịch sự & Cụm từ (10 câu)', 'Bài luyện theo chuyên đề Part 1 tập trung vào thì quá khứ hoàn thành, bị động/modal lịch sự và collocation ngắn.', 'READING', 'PART_PRACTICE', 'B1', 8, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(221, 'RD-P2-DRILL-02', 'Reading Part 2: Sắp xếp câu — Đời sống & Công việc (3 bài)', '3 bài sắp xếp 5 câu A–E theo mạch liên kết (Lost Wallet, New Laptop, Office Assistant).', 'READING', 'PART_PRACTICE', 'B1', 10, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(222, 'LS-P1-DRILL-02', 'Listening Part 1: Giá tiền, Tính nhẩm & Chỉ đường (6 câu)', 'Luyện phản xạ bắt số tiền, phép tính nhẩm đơn giản và bẫy địa điểm/chỉ đường.', 'LISTENING', 'PART_PRACTICE', 'B1', 10, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(223, 'LS-P3-DRILL-02', 'Listening Part 3: Hội thoại Job Interview & Holiday (8 câu)', 'Luyện bắt tín hiệu đồng tình / phản đối để chọn chính xác Man, Woman hay Both.', 'LISTENING', 'PART_PRACTICE', 'B2', 12, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED');

INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES
(220, 220, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(221, 221, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(222, 222, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(223, 223, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);

INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(220, 220, 1, 'Reading Part 1 — Thì & Lịch sự', 'Đọc trọn câu và chọn đáp án phù hợp nhất.', 8, TRUE, 1),
(221, 221, 2, 'Reading Part 2 — Sắp xếp câu', 'Dùng nút Lên/Xuống để sắp xếp đúng trình tự câu chuyện.', 10, TRUE, 1),
(222, 222, 1, 'Listening Part 1 — Giá tiền & Chỉ đường', 'Nghe kỹ các con số và cụm từ phủ định/đổi ý.', 10, TRUE, 1),
(223, 223, 3, 'Listening Part 3 — Man / Woman / Both', 'Xác định ai đồng tình với từng nhận định trong hội thoại.', 12, TRUE, 1);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(220, 370, 1, 1), (220, 371, 1, 2), (220, 372, 1, 3), (220, 373, 1, 4), (220, 374, 1, 5),
(220, 375, 1, 6), (220, 376, 1, 7), (220, 377, 1, 8), (220, 378, 1, 9), (220, 379, 1, 10),
(221, 380, 1, 1), (221, 381, 1, 2), (221, 382, 1, 3),
(222, 383, 1, 1), (222, 384, 1, 2), (222, 385, 1, 3), (222, 386, 1, 4), (222, 387, 1, 5), (222, 388, 1, 6),
(223, 389, 1, 1), (223, 390, 1, 2), (223, 391, 1, 3), (223, 392, 1, 4),
(223, 393, 1, 5), (223, 394, 1, 6), (223, 395, 1, 7), (223, 396, 1, 8);

ALTER TABLE question_groups ALTER COLUMN id RESTART WITH 400;
ALTER TABLE questions ALTER COLUMN id RESTART WITH 500;
ALTER TABLE exams ALTER COLUMN id RESTART WITH 300;
ALTER TABLE exam_versions ALTER COLUMN id RESTART WITH 300;
ALTER TABLE exam_sections ALTER COLUMN id RESTART WITH 300;
