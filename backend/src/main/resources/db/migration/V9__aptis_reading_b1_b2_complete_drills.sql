-- =============================================================================
-- V9: APTIS ESOL General Reading B1–B2 (Hướng dẫn 8 buổi & 8 bài luyện theo Part/Topic)
-- Source: docs/materials/20_aptis_reading_b1_b2_huong_dan_va_bai_luyen.md
-- Adds:
--   - 1 Lesson (id=230): Lộ trình 8 buổi, phương pháp 4 Part & từ vựng theo chủ đề
--   - 8 Interactive Reading Topic Drills (Exams 230..237, Groups 401..416, Questions 501..532)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. LESSON 230: Lộ trình ôn Reading 8 buổi & Phương pháp 4 Part (B1–B2)
-- -----------------------------------------------------------------------------
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (
    230, 'READING', 1, 'education',
    'Reading B1–B2: Lộ trình ôn 8 buổi, Phương pháp 4 Part & Từ vựng theo chủ đề',
    'B1', 'PUBLISHED',
    'Hệ thống quy trình làm bài chi tiết cho 4 Part Reading (35 phút), bảng từ vựng theo chủ đề và kế hoạch ôn tập 8 buổi kèm cách chữa lỗi theo bằng chứng.',
    'Phân bổ thời gian tham khảo (35 phút): Part 1: 4 phút | Part 2: 8 phút | Part 3: 8 phút | Part 4: 13 phút | Kiểm tra: 2 phút.
Kế hoạch 8 buổi:
- Buổi 1: Part 1 (Education & Clubs — Bài 1.1–1.2), chữa và ghi 10 cụm từ.
- Buổi 2: Part 1 (Travel & Daily Life — Bài 1.3–1.4) + làm lại câu sai.
- Buổi 3: Part 2 (Education & Work — Bài 2.1–2.2), đánh dấu đại từ và mốc thời gian.
- Buổi 4: Part 2 (Community & Travel — Bài 2.3–2.4), tự giải thích từng cặp câu.
- Buổi 5: Part 3 (Online Learning — Bài 3.1–3.2), ghi paraphrase và quan điểm sau but.
- Buổi 6: Part 3 (Environment & Local Life — Bài 3.3–3.4), luyện xác định quan điểm thay đổi.
- Buổi 7: Part 4 (Health & Lifestyle — Bài 4.1–4.2), tóm tắt từng đoạn 3–6 từ trước khi ghép.
- Buổi 8: Part 4 (Technology & Work — Bài 4.3–4.4) + xem lại sổ lỗi.',
    '- Part 1: Chọn chỉ vì thấy từ quen hoặc đúng ngữ pháp nhưng sai nghĩa ngữ cảnh.
- Part 2: Mặc định câu có "However" hay thì hiện tại luôn đứng cuối mà không kiểm tra đại từ thay thế.
- Part 3: Chọn vì trùng 1 từ khóa mà bỏ qua mệnh đề sau "but / although / however".
- Part 4: Bị tiêu đề bẫy đánh lừa vì chỉ nhắc 1 ví dụ phụ thay vì ý bao quát cả đoạn.',
    'Curated from Google Docs: APTIS ESOL General Reading B1–B2'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES
(230, 1, 'Key cần nhớ cho 4 Part Reading',
 '• Part 1 (Sentence Comprehension): Xét đồng thời nghĩa + ngữ pháp + cụm từ cố định (collocation). Đọc toàn email trước khi điền.
• Part 2 (Text Cohesion): Chủ đề câu 1 → gạch đại từ (he/she/it/they/this/these) → ghép cặp nguyên nhân–kết quả / thời gian → đọc lại cả 6 câu.
• Part 3 (Opinion Matching): Tìm paraphrase (expensive = costs too much; changed opinion = used to doubt but now supports), chú ý quan điểm sau but/although/no longer.
• Part 4 (Long Text): Tự tóm tắt mỗi đoạn 3–6 từ tiếng Việt trước khi nhìn tiêu đề, đối chiếu phạm vi và loại trừ 2 tiêu đề thừa.',
 'At first I thought the course was pointless, but it taught me useful skills. -> Quan điểm hiện tại nằm sau "but".'),
(230, 2, 'Từ vựng trọng tâm theo chủ đề Reading B1–B2',
 '• Education & Clubs: enrol in (đăng ký), deadline (hạn chót), attend (tham dự), equipment (thiết bị), feedback (phản hồi).
• Travel & Daily Life: delay (trì hoãn), platform (sân ga), reservation (đặt chỗ), refund (hoàn tiền), amend (điều chỉnh).
• Online Learning & Work: flexible (linh hoạt), interaction (tương tác), self-discipline (tính tự giác), remote work (làm việc từ xa), collaboration (hợp tác), privacy (quyền riêng tư).
• Environment & Health: reliable (đáng tin cậy), affordable (giá phải chăng), sustainable (bền vững), routine (thói quen), setback (trở ngại), wellbeing (sức khỏe toàn diện).',
 'Please contact reception if you would prefer to amend your booking. We apologise for any inconvenience caused.');

-- -----------------------------------------------------------------------------
-- 2. PART 1 DRILLS (Exams 230 & 231, Groups 401..404, Questions 501..520)
-- -----------------------------------------------------------------------------
INSERT INTO question_groups (id, skill, part_number, title, passage_text, max_plays_exam, estimated_level) VALUES
(401, 'READING', 1, 'Bài 1.1 (B1) — College Photography Club',
 'Hi Mia,
Our college photography club will (1) ___ a course next month. You can (2) ___ online before Friday. The first class starts (3) ___ 6 p.m. Please bring a camera if you have (4) ___. If not, the club can lend you one. I hope you can (5) ___ us!',
 2, 'B1'),
(402, 'READING', 1, 'Bài 1.2 (B1+) — Group Presentation Reminder',
 'Dear students,
Your presentation is due next Monday. Please (1) ___ a topic connected with technology. Work in groups of three and (2) ___ your ideas before writing the slides. Each group should speak for no (3) ___ than ten minutes. You may use pictures, but remember to (4) ___ where they came from. Finally, send me your slides (5) ___ email.',
 2, 'B1'),
(403, 'READING', 1, 'Bài 1.3 (B1) — Train to Brighton',
 'Hi Tom,
Our train to Brighton has been (1) ___ because of heavy rain. It will now leave from platform 3, (2) ___ of platform 1. Please arrive early so we have time to (3) ___ the departure board. I have already bought our tickets, so you don''t need to buy (4) ___. If the service is cancelled, we can ask for a (5) ___.',
 2, 'B1'),
(404, 'READING', 1, 'Bài 1.4 (B2) — Hotel Pool Maintenance Notice',
 'Dear guest,
We regret to inform you that the swimming pool is temporarily (1) ___ for maintenance. The work is expected to be completed by Thursday, although this may change (2) ___ further repairs are needed. In the meantime, guests may use the gym at no extra (3) ___. Please contact reception if you would prefer to (4) ___ your booking. We apologise for any (5) ___ caused.',
 2, 'B2');

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES
-- Bài 1.1 (501..505)
(501, 401, 'READING', 1, 'MCQ', '[Bài 1.1 — Chỗ trống (1)] Our college photography club will (1) ___ a course next month.', 'B1', 'education', 'PUBLISHED'),
(502, 401, 'READING', 1, 'MCQ', '[Bài 1.1 — Chỗ trống (2)] You can (2) ___ online before Friday.', 'B1', 'education', 'PUBLISHED'),
(503, 401, 'READING', 1, 'MCQ', '[Bài 1.1 — Chỗ trống (3)] The first class starts (3) ___ 6 p.m.', 'B1', 'education', 'PUBLISHED'),
(504, 401, 'READING', 1, 'MCQ', '[Bài 1.1 — Chỗ trống (4)] Please bring a camera if you have (4) ___.', 'B1', 'education', 'PUBLISHED'),
(505, 401, 'READING', 1, 'MCQ', '[Bài 1.1 — Chỗ trống (5)] I hope you can (5) ___ us!', 'B1', 'education', 'PUBLISHED'),
-- Bài 1.2 (506..510)
(506, 402, 'READING', 1, 'MCQ', '[Bài 1.2 — Chỗ trống (1)] Please (1) ___ a topic connected with technology.', 'B1', 'education', 'PUBLISHED'),
(507, 402, 'READING', 1, 'MCQ', '[Bài 1.2 — Chỗ trống (2)] Work in groups of three and (2) ___ your ideas before writing the slides.', 'B1', 'education', 'PUBLISHED'),
(508, 402, 'READING', 1, 'MCQ', '[Bài 1.2 — Chỗ trống (3)] Each group should speak for no (3) ___ than ten minutes.', 'B1', 'education', 'PUBLISHED'),
(509, 402, 'READING', 1, 'MCQ', '[Bài 1.2 — Chỗ trống (4)] You may use pictures, but remember to (4) ___ where they came from.', 'B1', 'education', 'PUBLISHED'),
(510, 402, 'READING', 1, 'MCQ', '[Bài 1.2 — Chỗ trống (5)] Finally, send me your slides (5) ___ email.', 'B1', 'education', 'PUBLISHED'),
-- Bài 1.3 (511..515)
(511, 403, 'READING', 1, 'MCQ', '[Bài 1.3 — Chỗ trống (1)] Our train to Brighton has been (1) ___ because of heavy rain.', 'B1', 'travel', 'PUBLISHED'),
(512, 403, 'READING', 1, 'MCQ', '[Bài 1.3 — Chỗ trống (2)] It will now leave from platform 3, (2) ___ of platform 1.', 'B1', 'travel', 'PUBLISHED'),
(513, 403, 'READING', 1, 'MCQ', '[Bài 1.3 — Chỗ trống (3)] Please arrive early so we have time to (3) ___ the departure board.', 'B1', 'travel', 'PUBLISHED'),
(514, 403, 'READING', 1, 'MCQ', '[Bài 1.3 — Chỗ trống (4)] I have already bought our tickets, so you don''t need to buy (4) ___.', 'B1', 'travel', 'PUBLISHED'),
(515, 403, 'READING', 1, 'MCQ', '[Bài 1.3 — Chỗ trống (5)] If the service is cancelled, we can ask for a (5) ___.', 'B1', 'travel', 'PUBLISHED'),
-- Bài 1.4 (516..520)
(516, 404, 'READING', 1, 'MCQ', '[Bài 1.4 — Chỗ trống (1)] The swimming pool is temporarily (1) ___ for maintenance.', 'B2', 'travel', 'PUBLISHED'),
(517, 404, 'READING', 1, 'MCQ', '[Bài 1.4 — Chỗ trống (2)] ...although this may change (2) ___ further repairs are needed.', 'B2', 'travel', 'PUBLISHED'),
(518, 404, 'READING', 1, 'MCQ', '[Bài 1.4 — Chỗ trống (3)] Guests may use the gym at no extra (3) ___.', 'B2', 'travel', 'PUBLISHED'),
(519, 404, 'READING', 1, 'MCQ', '[Bài 1.4 — Chỗ trống (4)] Please contact reception if you would prefer to (4) ___ your booking.', 'B2', 'travel', 'PUBLISHED'),
(520, 404, 'READING', 1, 'MCQ', '[Bài 1.4 — Chỗ trống (5)] We apologise for any (5) ___ caused.', 'B2', 'travel', 'PUBLISHED');

INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES
(501,'A','run',1),(501,'B','close',2),(501,'C','borrow',3),
(502,'A','register',1),(502,'B','repair',2),(502,'C','return',3),
(503,'A','at',1),(503,'B','on',2),(503,'C','in',3),
(504,'A','one',1),(504,'B','them',2),(504,'C','another',3),
(505,'A','join',1),(505,'B','leave',2),(505,'C','lose',3),
(506,'A','choose',1),(506,'B','spend',2),(506,'C','lend',3),
(507,'A','discuss',1),(507,'B','refuse',2),(507,'C','cancel',3),
(508,'A','more',1),(508,'B','many',2),(508,'C','much',3),
(509,'A','mention',1),(509,'B','miss',2),(509,'C','borrow',3),
(510,'A','by',1),(510,'B','at',2),(510,'C','on',3),
(511,'A','delayed',1),(511,'B','borrowed',2),(511,'C','planted',3),
(512,'A','instead',1),(512,'B','except',2),(512,'C','apart',3),
(513,'A','check',1),(513,'B','spend',2),(513,'C','cook',3),
(514,'A','any',1),(514,'B','some',2),(514,'C','much',3),
(515,'A','refund',1),(515,'B','journey',2),(515,'C','suitcase',3),
(516,'A','closed',1),(516,'B','crowded',2),(516,'C','booked',3),
(517,'A','if',1),(517,'B','unless',2),(517,'C','despite',3),
(518,'A','charge',1),(518,'B','journey',2),(518,'C','permission',3),
(519,'A','amend',1),(519,'B','attend',2),(519,'C','describe',3),
(520,'A','inconvenience',1),(520,'B','achievement',2),(520,'C','invitation',3);

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(501,'{"optionKey":"A"}',FALSE),(502,'{"optionKey":"A"}',FALSE),(503,'{"optionKey":"A"}',FALSE),(504,'{"optionKey":"A"}',FALSE),(505,'{"optionKey":"A"}',FALSE),
(506,'{"optionKey":"A"}',FALSE),(507,'{"optionKey":"A"}',FALSE),(508,'{"optionKey":"A"}',FALSE),(509,'{"optionKey":"A"}',FALSE),(510,'{"optionKey":"A"}',FALSE),
(511,'{"optionKey":"A"}',FALSE),(512,'{"optionKey":"A"}',FALSE),(513,'{"optionKey":"A"}',FALSE),(514,'{"optionKey":"A"}',FALSE),(515,'{"optionKey":"A"}',FALSE),
(516,'{"optionKey":"A"}',FALSE),(517,'{"optionKey":"A"}',FALSE),(518,'{"optionKey":"A"}',FALSE),(519,'{"optionKey":"A"}',FALSE),(520,'{"optionKey":"A"}',FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(501,'run a course = tổ chức một khóa học.'),
(502,'register online = đăng ký trực tuyến.'),
(503,'at + giờ cụ thể (at 6 p.m.).'),
(504,'one thay thế cho danh từ đếm được số ít "a camera".'),
(505,'join us = tham gia cùng chúng tôi.'),
(506,'choose a topic = chọn chủ đề.'),
(507,'discuss your ideas = thảo luận ý tưởng.'),
(508,'no more than = không quá (10 phút).'),
(509,'mention where they came from = nêu nguồn ảnh.'),
(510,'by email = qua email.'),
(511,'delayed = bị trì hoãn do mưa lớn.'),
(512,'instead of = thay vì (sân ga 1).'),
(513,'check the departure board = kiểm tra bảng giờ tàu.'),
(514,'any dùng trong câu phủ định (don''t need to buy any).'),
(515,'ask for a refund = yêu cầu hoàn tiền khi chuyến bị hủy.'),
(516,'closed for maintenance = đóng cửa để bảo trì.'),
(517,'if = nếu cần sửa chữa thêm.'),
(518,'at no extra charge = không thu thêm phụ phí.'),
(519,'amend your booking = điều chỉnh đơn đặt phòng.'),
(520,'apologise for any inconvenience caused = xin lỗi vì bất kỳ sự bất tiện nào.');

-- -----------------------------------------------------------------------------
-- 3. PART 2 DRILLS (Exams 232 & 233, Groups 405..408, Questions 521..524)
-- -----------------------------------------------------------------------------
INSERT INTO question_groups (id, skill, part_number, title, passage_text, max_plays_exam, estimated_level) VALUES
(405, 'READING', 2, 'Bài 2.1 (B1) — Nina''s Weekend Job', 'Câu đầu cố định: Last month, Nina saw an advertisement for a weekend job.', 2, 'B1'),
(406, 'READING', 2, 'Bài 2.2 (B1+) — Group Presentation on Recycling', 'Câu đầu cố định: Our teacher asked us to prepare a group presentation about recycling.', 2, 'B1'),
(407, 'READING', 2, 'Bài 2.3 (B1) — Neighbourhood Park Clean-up', 'Câu đầu cố định: Our neighbourhood park was full of litter after a festival.', 2, 'B1'),
(408, 'READING', 2, 'Bài 2.4 (B2) — Coastal Cycling Trip', 'Câu đầu cố định: Ella planned a cycling trip along the coast with two friends.', 2, 'B2');

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(521, 405, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo thứ tự hợp lý sau câu đầu ("Last month, Nina saw an advertisement for a weekend job."):',
 '{"items":[{"id":"A","text":"She filled in the application form that evening."},{"id":"B","text":"During the meeting, the manager asked about her experience."},{"id":"C","text":"A week later, the manager invited her to an interview."},{"id":"D","text":"Two days after the interview, Nina was offered the job."},{"id":"E","text":"She accepted the offer and started work on Saturday."}]}',
 'B1', 'work', 'PUBLISHED'),
(522, 406, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo thứ tự hợp lý sau câu đầu ("Our teacher asked us to prepare a group presentation about recycling."):',
 '{"items":[{"id":"A","text":"Once the research was complete, we divided the information into three sections."},{"id":"B","text":"We first met in the library to decide what each person would research."},{"id":"C","text":"As a result, our presentation was clear and finished on time."},{"id":"D","text":"Each member then created slides for one of those sections."},{"id":"E","text":"Before presenting, we practised together and checked the timing."}]}',
 'B1', 'education', 'PUBLISHED'),
(523, 407, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo thứ tự hợp lý sau câu đầu ("Our neighbourhood park was full of litter after a festival."):',
 '{"items":[{"id":"A","text":"By noon, they had collected ten bags of rubbish."},{"id":"B","text":"A local group therefore organised a clean-up for Saturday."},{"id":"C","text":"The council later thanked them and took the bags away."},{"id":"D","text":"On that morning, twenty volunteers met at the park entrance."},{"id":"E","text":"They then worked in small teams to clean different areas."}]}',
 'B1', 'community', 'PUBLISHED'),
(524, 408, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo thứ tự hợp lý sau câu đầu ("Ella planned a cycling trip along the coast with two friends."):',
 '{"items":[{"id":"A","text":"That alternative route passed several villages and avoided the exposed coastal road."},{"id":"B","text":"Although they were disappointed, they agreed that safety mattered more."},{"id":"C","text":"The night before departure, a storm warning was issued for the area."},{"id":"D","text":"After checking the forecast again, they chose a route farther inland."},{"id":"E","text":"In the end, the group enjoyed the trip despite changing the original plan."}]}',
 'B2', 'travel', 'PUBLISHED');

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(521, '{"order":["A","C","B","D","E"]}', FALSE),
(522, '{"order":["B","A","D","E","C"]}', FALSE),
(523, '{"order":["B","D","E","A","C"]}', FALSE),
(524, '{"order":["C","B","D","A","E"]}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(521, 'A–C–B–D–E: điền đơn (A) → lời mời phỏng vấn (C) → during the meeting = buổi phỏng vấn (B) → nhận offer (D) → đồng ý và đi làm (E).'),
(522, 'B–A–D–E–C: họp phân công nghiên cứu (B) → hoàn tất nghiên cứu, chia 3 phần (A) → tạo slide cho "those sections" (D) → tập thuyết trình (E) → kết quả "As a result" (C).'),
(523, 'B–D–E–A–C: rác nên tổ chức dọn ngày Thứ Bảy (B) → "On that morning" = sáng Thứ Bảy (D) → "They" = tình nguyện viên chia nhóm dọn (E) → đến trưa thu 10 túi (A) → hội đồng cảm ơn và thu túi (C).'),
(524, 'C–B–D–A–E: cảnh báo bão (C) → thất vọng nhưng ưu tiên an toàn (B) → chọn tuyến đất liền (D) → "That alternative route" mô tả tuyến (A) → kết quả cuối chuyến đi (E).');

-- -----------------------------------------------------------------------------
-- 4. PART 3 DRILLS (Exams 234 & 235, Groups 409..412, Questions 525..528)
-- -----------------------------------------------------------------------------
INSERT INTO question_groups (id, skill, part_number, title, passage_text, max_plays_exam, estimated_level) VALUES
(409, 'READING', 3, 'Bài 3.1 (B1+) — Online Learning (4 ý kiến A–D)',
 'A. Mai: Online classes fit around my part-time job. I can watch a recording when my shift ends, although I sometimes miss chatting with classmates.
B. Ben: I used to doubt online courses. After taking a design class, I realised that a good teacher can make them engaging.
C. Linh: Studying at home is cheaper because I don''t pay for transport. My problem is that family noise makes it hard to concentrate.
D. Alex: The lessons are convenient, but without a fixed timetable I often postpone my work. I need to plan each week carefully.',
 2, 'B1'),
(410, 'READING', 3, 'Bài 3.2 (B2) — Online Learning Challenges (4 ý kiến A–D)',
 'A. Nia: Recorded lectures are useful for reviewing difficult points, but I would not replace all classroom discussion with them.
B. Omar: I once thought online study would be isolating. Regular small-group projects proved otherwise, although arranging a meeting across time zones remains difficult.
C. Vy: The course was advertised as flexible, yet all assessments had to be submitted during working hours. My employer eventually allowed me time off.
D. Leo: I enjoy choosing when to study. However, when a website fails, getting technical help quickly matters more to me than having extra features.',
 2, 'B2'),
(411, 'READING', 3, 'Bài 3.3 (B1+) — Environment & Local Life (4 ý kiến A–D)',
 'A. An: I cycle to work because it saves money, although I avoid the main road at busy times.
B. Beth: I used to drive everywhere. Since the new bus route opened, I have sold my car.
C. Chi: I like the idea of recycling, but the nearest collection point is too far from my home.
D. Dan: The community garden gives neighbours a chance to meet. The vegetables are a welcome extra.',
 2, 'B1'),
(412, 'READING', 3, 'Bài 3.4 (B2) — Local Initiatives & Sustainability (4 ý kiến A–D)',
 'A. Farah: The repair café reduces waste and teaches useful skills. I only wish it opened later, because my job prevents me from attending during the day.
B. Minh: Our town introduced shared bicycles. I support the idea, but several stations are frequently empty when commuters need them most.
C. Rosa: I was sceptical about the garden initially. Once I saw children learning where food comes from, I volunteered to help.
D. Tom: The market has fewer plastic packages, but some unpackaged products cost more. Subsidies might help families participate.',
 2, 'B2');

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(525, 409, 'READING', 3, 'MATCHING', 'Bài 3.1 (Online Learning) — Ghép 7 câu hỏi (Q1–Q7) với đúng người (A, B, C hoặc D; có thể chọn lặp lại):',
 '{"leftItems":[{"id":"Q1","text":"1. mentions changing their opinion?"},{"id":"Q2","text":"2. values being able to study after work?"},{"id":"Q3","text":"3. finds other people at home distracting?"},{"id":"Q4","text":"4. misses some social contact?"},{"id":"Q5","text":"5. needs better time management?"},{"id":"Q6","text":"6. saves money on travel?"},{"id":"Q7","text":"7. was pleasantly surprised by a course?"}],"rightItems":[{"id":"A","text":"A. Mai"},{"id":"B","text":"B. Ben"},{"id":"C","text":"C. Linh"},{"id":"D","text":"D. Alex"}]}',
 'B1', 'education', 'PUBLISHED'),
(526, 410, 'READING', 3, 'MATCHING', 'Bài 3.2 (Online Learning B2) — Ghép 7 câu hỏi (Q1–Q7) với đúng người (A, B, C hoặc D):',
 '{"leftItems":[{"id":"Q1","text":"1. initially feared loneliness?"},{"id":"Q2","text":"2. believes two modes of learning should be combined?"},{"id":"Q3","text":"3. found a promised benefit limited in practice?"},{"id":"Q4","text":"4. needed cooperation from someone at work?"},{"id":"Q5","text":"5. mentions a challenge caused by participants'' locations?"},{"id":"Q6","text":"6. prioritises reliable assistance?"},{"id":"Q7","text":"7. replays material to understand it better?"}],"rightItems":[{"id":"A","text":"A. Nia"},{"id":"B","text":"B. Omar"},{"id":"C","text":"C. Vy"},{"id":"D","text":"D. Leo"}]}',
 'B2', 'education', 'PUBLISHED'),
(527, 411, 'READING', 3, 'MATCHING', 'Bài 3.3 (Environment & Local Life) — Ghép 7 câu hỏi (Q1–Q7) với đúng người (A, B, C hoặc D):',
 '{"leftItems":[{"id":"Q1","text":"1. changed their regular transport?"},{"id":"Q2","text":"2. values meeting people most?"},{"id":"Q3","text":"3. finds a service inconveniently located?"},{"id":"Q4","text":"4. avoids a route because of traffic?"},{"id":"Q5","text":"5. no longer owns a car?"},{"id":"Q6","text":"6. mentions a financial benefit?"},{"id":"Q7","text":"7. appreciates a garden''s social benefit?"}],"rightItems":[{"id":"A","text":"A. An"},{"id":"B","text":"B. Beth"},{"id":"C","text":"C. Chi"},{"id":"D","text":"D. Dan"}]}',
 'B1', 'environment', 'PUBLISHED'),
(528, 412, 'READING', 3, 'MATCHING', 'Bài 3.4 (Local Initiatives B2) — Ghép 7 câu hỏi (Q1–Q7) với đúng người (A, B, C hoặc D):',
 '{"leftItems":[{"id":"Q1","text":"1. suggests financial support?"},{"id":"Q2","text":"2. changed their attitude after seeing an educational benefit?"},{"id":"Q3","text":"3. is prevented from participating by opening hours?"},{"id":"Q4","text":"4. questions the reliability of a transport scheme?"},{"id":"Q5","text":"5. mentions learning practical skills?"},{"id":"Q6","text":"6. worries about affordability?"},{"id":"Q7","text":"7. became a volunteer?"}],"rightItems":[{"id":"A","text":"A. Farah"},{"id":"B","text":"B. Minh"},{"id":"C","text":"C. Rosa"},{"id":"D","text":"D. Tom"}]}',
 'B2', 'environment', 'PUBLISHED');

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(525, '{"pairs":{"Q1":"B","Q2":"A","Q3":"C","Q4":"A","Q5":"D","Q6":"C","Q7":"B"}}', FALSE),
(526, '{"pairs":{"Q1":"B","Q2":"A","Q3":"C","Q4":"C","Q5":"B","Q6":"D","Q7":"A"}}', FALSE),
(527, '{"pairs":{"Q1":"B","Q2":"D","Q3":"C","Q4":"A","Q5":"B","Q6":"A","Q7":"D"}}', FALSE),
(528, '{"pairs":{"Q1":"D","Q2":"C","Q3":"A","Q4":"B","Q5":"A","Q6":"D","Q7":"C"}}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(525, '1B (used to doubt -> realised), 2A (when my shift ends), 3C (family noise), 4A (miss chatting), 5D (postpone / plan each week), 6C (cheaper, no transport), 7B (engaging design class).'),
(526, '1B (thought isolating), 2A (would not replace all classroom discussion), 3C (advertised as flexible yet assessments in working hours), 4C (employer allowed time off), 5B (across time zones), 6D (technical help quickly), 7A (reviewing difficult points).'),
(527, '1B (sold car for bus), 2D (chance to meet), 3C (collection point too far), 4A (avoid main road at busy times), 5B (sold my car), 6A (saves money), 7D (neighbours meet).'),
(528, '1D (subsidies), 2C (sceptical initially -> children learning), 3A (wish it opened later), 4B (stations frequently empty), 5A (teaches useful skills), 6D (cost more), 7C (volunteered to help).');

-- -----------------------------------------------------------------------------
-- 5. PART 4 DRILLS (Exams 236 & 237, Groups 413..416, Questions 529..532)
-- -----------------------------------------------------------------------------
INSERT INTO question_groups (id, skill, part_number, title, passage_text, max_plays_exam, estimated_level) VALUES
(413, 'READING', 4, 'Bài 4.1 (B1+/B2) — Health & Sustainable Habits (7 đoạn)',
 'Paragraph 1: People often focus on one aspect of health, such as exercise, while ignoring sleep and stress. Yet these factors affect one another. A useful plan therefore considers movement, rest and emotional needs together.

Paragraph 2: An advertisement promises dramatic improvements in a week. Such claims can be attractive, but a routine that depends on extreme restrictions is difficult to maintain. Lasting progress rarely comes from a single shortcut.

Paragraph 3: Instead of attempting an hour at the gym every day, a busy person might start with a ten-minute walk after lunch. Because the activity fits an ordinary schedule, it is easier to repeat and gradually increase.

Paragraph 4: A walking group offers more than exercise. Members talk, encourage one another and are more likely to return because someone is expecting them. The social connection can help the activity become a regular habit.

Paragraph 5: Keeping a simple diary of bedtimes, energy levels and exercise can reveal patterns. The purpose is not to judge every imperfect day, but to see which routines are helping over several weeks.

Paragraph 6: People learning a new skill sometimes stay up late to practise. However, adequate rest helps the brain process new information, making sleep part of learning rather than wasted time.

Paragraph 7: An injury or busy week can interrupt a routine. Rather than abandoning the plan entirely, a person may temporarily choose a gentler activity or shorter session and return gradually when circumstances improve.',
 2, 'B2'),
(414, 'READING', 4, 'Bài 4.2 (B2) — Workplace & Public Health Programmes (7 đoạn)',
 'Paragraph 1: A workplace health programme measured success only by the number of participants who lost weight. This overlooked improvements in sleep, fitness and mood. Using several indicators would give a fuller picture.

Paragraph 2: Free exercise classes attracted many people, yet those who worked evening shifts could not attend. Offering the same service at different times may allow a wider range of residents to participate.

Paragraph 3: Some social media posts present individual stories as proof that a particular diet works for everyone. Before adopting the advice, readers should consider the quality of the research and whether the findings apply to them.

Paragraph 4: A campaign encouraged people to exercise by displaying only photographs of elite athletes. Some beginners reported feeling that they did not belong. More varied images could make the message welcoming.

Paragraph 5: A person who wants to sleep earlier may find a sudden two-hour change unrealistic. Moving bedtime forward by a few minutes each week can make the new routine easier to maintain.

Paragraph 6: When motivation falls, a friend or group can provide encouragement and practical suggestions. Knowing that setbacks are common may help someone resume a routine after a difficult week.

Paragraph 7: A company launched a step-count competition to promote activity. Some employees found it motivating, while others felt pressured to ignore their own physical limits. A flexible personal target might suit a wider range of people.',
 2, 'B2'),
(415, 'READING', 4, 'Bài 4.3 (B1+/B2) — Technology & Remote Work Basics (7 đoạn)',
 'Paragraph 1: Remote work removes the daily journey for many employees. They can use the saved time to rest or spend time with family, although not every job can be done from home.

Paragraph 2: When colleagues do not share an office, a short written update can explain who is responsible for each task and when it is due. This reduces misunderstandings and repeated work.

Paragraph 3: A company tested a new messaging system with one team before introducing it everywhere. Feedback revealed that notifications were too frequent, so the settings were changed.

Paragraph 4: Video calls are useful, but people may miss casual conversations that happen naturally in an office. Some teams arrange optional online coffee breaks to maintain social connections.

Paragraph 5: Documents containing personal data should be shared only with people who need them. Staff also need clear instructions about where such information may be stored.

Paragraph 6: A website with captions, readable text and keyboard navigation can be used by people with different needs. Testing with actual users helps identify barriers designers may miss.

Paragraph 7: Staring at a screen for long periods can be tiring. Getting up, stretching or looking away for a short time gives people a chance to rest before returning to work.',
 2, 'B2'),
(416, 'READING', 4, 'Bài 4.4 (B2) — Hybrid Work & Digital Workplace Policy (7 đoạn)',
 'Paragraph 1: Managers sometimes assume employees are productive if their online status stays green. A more meaningful approach is to agree on outcomes and review the quality of completed work.

Paragraph 2: Working from home can remove commuting, but some people struggle to stop working at the end of the day. A clear finishing time helps protect personal time.

Paragraph 3: A team trialled a hybrid schedule and discovered that remote staff often missed decisions made in informal office conversations. The team began recording those decisions in a shared document.

Paragraph 4: Meetings can be efficient online when participants only need a brief update. Complex design problems, however, may benefit from a shared physical workspace. Neither setting is ideal for every activity.

Paragraph 5: If promotions depend mainly on being seen in the office, employees who work remotely may have fewer opportunities even when their performance is equally strong. Transparent criteria can help address this.

Paragraph 6: New employees often learn by hearing colleagues discuss small problems. Teams can create mentoring sessions or question periods so that such learning remains possible across locations.

Paragraph 7: Adding one app after another may appear to improve communication, yet staff then spend time checking several systems and maintaining subscriptions. Teams should review which tools they actually need.',
 2, 'B2');

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(529, 413, 'READING', 4, 'MATCHING', 'Bài 4.1 (Health & Sustainable Habits) — Ghép 7 đoạn văn (Paragraph 1–7) với tiêu đề A–I (dùng mỗi tiêu đề 1 lần, có 2 tiêu đề thừa):',
 '{"leftItems":[{"id":"P1","text":"Paragraph 1"},{"id":"P2","text":"Paragraph 2"},{"id":"P3","text":"Paragraph 3"},{"id":"P4","text":"Paragraph 4"},{"id":"P5","text":"Paragraph 5"},{"id":"P6","text":"Paragraph 6"},{"id":"P7","text":"Paragraph 7"}],"rightItems":[{"id":"A","text":"A. Small changes that last"},{"id":"B","text":"B. The value of shared activity"},{"id":"C","text":"C. Why sleep supports learning"},{"id":"D","text":"D. A misleading quick solution"},{"id":"E","text":"E. Adapting to an unexpected problem"},{"id":"F","text":"F. A practical way to monitor habits"},{"id":"G","text":"G. Balancing several aspects of health"},{"id":"H","text":"H. Building a new sports centre"},{"id":"I","text":"I. The history of professional sport"}]}',
 'B2', 'health', 'PUBLISHED'),
(530, 414, 'READING', 4, 'MATCHING', 'Bài 4.2 (Workplace & Public Health B2) — Ghép 7 đoạn văn (Paragraph 1–7) với tiêu đề A–I (có 2 tiêu đề thừa):',
 '{"leftItems":[{"id":"P1","text":"Paragraph 1"},{"id":"P2","text":"Paragraph 2"},{"id":"P3","text":"Paragraph 3"},{"id":"P4","text":"Paragraph 4"},{"id":"P5","text":"Paragraph 5"},{"id":"P6","text":"Paragraph 6"},{"id":"P7","text":"Paragraph 7"}],"rightItems":[{"id":"A","text":"A. A concern about unequal access"},{"id":"B","text":"B. A reason to examine the evidence"},{"id":"C","text":"C. Replacing personal goals with competition"},{"id":"D","text":"D. Support that makes change easier"},{"id":"E","text":"E. Limits of a single measurement"},{"id":"F","text":"F. A gradual adjustment to daily life"},{"id":"G","text":"G. An unintended effect of a popular message"},{"id":"H","text":"H. A new medical discovery"},{"id":"I","text":"I. Selling equipment internationally"}]}',
 'B2', 'health', 'PUBLISHED'),
(531, 415, 'READING', 4, 'MATCHING', 'Bài 4.3 (Technology & Remote Work) — Ghép 7 đoạn văn (Paragraph 1–7) với tiêu đề A–I (có 2 tiêu đề thừa):',
 '{"leftItems":[{"id":"P1","text":"Paragraph 1"},{"id":"P2","text":"Paragraph 2"},{"id":"P3","text":"Paragraph 3"},{"id":"P4","text":"Paragraph 4"},{"id":"P5","text":"Paragraph 5"},{"id":"P6","text":"Paragraph 6"},{"id":"P7","text":"Paragraph 7"}],"rightItems":[{"id":"A","text":"A. Working without a journey"},{"id":"B","text":"B. Learning from a trial"},{"id":"C","text":"C. Protecting private information"},{"id":"D","text":"D. The need for clear communication"},{"id":"E","text":"E. Making tools usable by more people"},{"id":"F","text":"F. A place for informal conversations"},{"id":"G","text":"G. An effective break from screens"},{"id":"H","text":"H. The origins of the internet"},{"id":"I","text":"I. The price of office furniture"}]}',
 'B2', 'technology', 'PUBLISHED'),
(532, 416, 'READING', 4, 'MATCHING', 'Bài 4.4 (Hybrid Work & Digital Policy B2) — Ghép 7 đoạn văn (Paragraph 1–7) với tiêu đề A–I (có 2 tiêu đề thừa):',
 '{"leftItems":[{"id":"P1","text":"Paragraph 1"},{"id":"P2","text":"Paragraph 2"},{"id":"P3","text":"Paragraph 3"},{"id":"P4","text":"Paragraph 4"},{"id":"P5","text":"Paragraph 5"},{"id":"P6","text":"Paragraph 6"},{"id":"P7","text":"Paragraph 7"}],"rightItems":[{"id":"A","text":"A. Flexibility can create new boundaries"},{"id":"B","text":"B. A trial uncovers an overlooked difficulty"},{"id":"C","text":"C. Measuring results instead of visible activity"},{"id":"D","text":"D. The risk of unequal participation"},{"id":"E","text":"E. A deliberate opportunity for informal learning"},{"id":"F","text":"F. The cost of retaining every digital tool"},{"id":"G","text":"G. An answer that depends on the task"},{"id":"H","text":"H. A ban on all remote work"},{"id":"I","text":"I. The invention of the smartphone"}]}',
 'B2', 'work', 'PUBLISHED');

INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(529, '{"pairs":{"P1":"G","P2":"D","P3":"A","P4":"B","P5":"F","P6":"C","P7":"E"}}', FALSE),
(530, '{"pairs":{"P1":"E","P2":"A","P3":"B","P4":"G","P5":"F","P6":"D","P7":"C"}}', FALSE),
(531, '{"pairs":{"P1":"A","P2":"D","P3":"B","P4":"F","P5":"C","P6":"E","P7":"G"}}', FALSE),
(532, '{"pairs":{"P1":"C","P2":"A","P3":"B","P4":"G","P5":"D","P6":"E","P7":"F"}}', FALSE);

INSERT INTO explanations (question_id, explanation_vi) VALUES
(529, '1G (xét nhiều mặt sức khỏe), 2D (lời hứa nhanh gây hiểu lầm), 3A (thay đổi nhỏ bền vững), 4B (nhóm tạo động lực), 5F (nhật ký theo dõi), 6C (giấc ngủ hỗ trợ học), 7E (thích ứng khi gặp trở ngại). H & I thừa.'),
(530, '1E (một chỉ số chưa đủ), 2A (giờ học bất bình đẳng ca tối), 3B (xem xét bằng chứng), 4G (tác dụng ngược của ảnh VĐV đỉnh cao), 5F (điều chỉnh dần), 6D (hỗ trợ từ bạn bè/nhóm), 7C (cạnh tranh bước chân thay vì mục tiêu cá nhân). H & I thừa.'),
(531, '1A (bỏ quãng đường đi lại), 2D (giao tiếp phân công rõ), 3B (rút kinh nghiệm từ thử nghiệm), 4F (trò chuyện không chính thức), 5C (bảo vệ dữ liệu riêng tư), 6E (thiết kế tiếp cận nhiều người dùng), 7G (nghỉ mắt khỏi màn hình). H & I thừa.'),
(532, '1C (đo kết quả thay vì chấm xanh online), 2A (đặt ranh giới giờ làm), 3B (thử nghiệm lộ ra điểm bị bỏ sót), 4G (tùy loại nhiệm vụ), 5D (nguy cơ bất bình đẳng thăng tiến), 6E (tạo cơ hội học hỏi không chính thức), 7F (chi phí & thời gian giữ nhiều app). H & I thừa.');

-- -----------------------------------------------------------------------------
-- 6. REGISTER THE 8 NEW READING TOPIC DRILLS (Exams 230..237)
-- -----------------------------------------------------------------------------
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES
(230, 'RD-P1-EDU-01', 'Reading Part 1 — Education & Clubs (Bài 1.1 & 1.2 · 10 câu)', '2 email ngắn về CLB nhiếp ảnh và bài thuyết trình nhóm; luyện collocation, giới từ và nghĩa ngữ cảnh.', 'READING', 'PART_PRACTICE', 'B1', 8, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(231, 'RD-P1-TRV-01', 'Reading Part 1 — Travel & Daily Life (Bài 1.3 & 1.4 · 10 câu)', '2 thông báo về tàu Brighton và bảo trì hồ bơi khách sạn (B1–B2); luyện phân biệt từ gần nghĩa.', 'READING', 'PART_PRACTICE', 'B2', 8, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(232, 'RD-P2-EDU-01', 'Reading Part 2 — Sắp xếp câu: Education & Work (Bài 2.1 & 2.2)', '2 bài sắp xếp 5 câu liên kết về Nina đi xin việc cuối tuần và chuẩn bị thuyết trình tái chế.', 'READING', 'PART_PRACTICE', 'B1', 8, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(233, 'RD-P2-COM-01', 'Reading Part 2 — Sắp xếp câu: Community & Travel (Bài 2.3 & 2.4)', '2 bài sắp xếp 5 câu B1–B2 về dọn rác công viên và đổi lộ trình đạp xe ven biển.', 'READING', 'PART_PRACTICE', 'B2', 8, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(234, 'RD-P3-ONL-01', 'Reading Part 3 — Ghép ý kiến: Online Learning (Bài 3.1 & 3.2)', '2 bộ ghép 7 ý kiến với 4 người A–D (B1+ & B2), luyện bắt paraphrase và mệnh đề đối lập sau but.', 'READING', 'PART_PRACTICE', 'B2', 12, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(235, 'RD-P3-ENV-01', 'Reading Part 3 — Ghép ý kiến: Environment & Local Life (Bài 3.3 & 3.4)', '2 bộ ghép 7 ý kiến về giao thông xanh, vườn cộng đồng và cửa hàng giảm nhựa.', 'READING', 'PART_PRACTICE', 'B2', 12, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(236, 'RD-P4-HLT-01', 'Reading Part 4 — Ghép tiêu đề: Health & Lifestyle (Bài 4.1 & 4.2)', '2 bài đọc dài 7 đoạn – 9 tiêu đề (thừa 2), rèn kỹ năng tóm tắt ý chính và tránh bẫy từ khóa.', 'READING', 'PART_PRACTICE', 'B2', 16, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED'),
(237, 'RD-P4-TEC-01', 'Reading Part 4 — Ghép tiêu đề: Technology & Work (Bài 4.3 & 4.4)', '2 bài đọc dài 7 đoạn – 9 tiêu đề về làm việc từ xa, hybrid work và công cụ số.', 'READING', 'PART_PRACTICE', 'B2', 16, FALSE, 'Bài luyện theo Part & Chủ đề', 'PUBLISHED');

INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES
(230, 230, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(231, 231, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(232, 232, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(233, 233, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(234, 234, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(235, 235, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(236, 236, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(237, 237, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);

INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(230, 230, 1, 'Reading Part 1 — Education & Clubs', 'Đọc toàn email bên trái rồi chọn từ phù hợp nhất cho từng chỗ trống.', 8, TRUE, 1),
(231, 231, 1, 'Reading Part 1 — Travel & Daily Life', 'Chú ý ngữ cảnh, phủ định và cụm từ cố định trong thông báo.', 8, TRUE, 1),
(232, 232, 2, 'Reading Part 2 — Education & Work', 'Sắp xếp 5 câu A–E theo mạch liên kết sau câu đầu cố định.', 8, TRUE, 1),
(233, 233, 2, 'Reading Part 2 — Community & Travel', 'Gạch chân đại từ và mốc thời gian trước khi chốt thứ tự.', 8, TRUE, 1),
(234, 234, 3, 'Reading Part 3 — Online Learning', 'Ghép 7 câu hỏi với đúng người A–D (một người có thể chọn nhiều lần).', 12, TRUE, 1),
(235, 235, 3, 'Reading Part 3 — Environment & Local Life', 'Tìm cách diễn đạt tương đương (paraphrase), tránh bẫy trùng từ.', 12, TRUE, 1),
(236, 236, 4, 'Reading Part 4 — Health & Lifestyle', 'Tóm tắt ý chính mỗi đoạn trước khi chọn tiêu đề; có 2 tiêu đề thừa.', 16, TRUE, 1),
(237, 237, 4, 'Reading Part 4 — Technology & Work', 'So phạm vi tiêu đề bao quát cả đoạn; có 2 tiêu đề thừa.', 16, TRUE, 1);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(230, 501, 1, 1), (230, 502, 1, 2), (230, 503, 1, 3), (230, 504, 1, 4), (230, 505, 1, 5),
(230, 506, 1, 6), (230, 507, 1, 7), (230, 508, 1, 8), (230, 509, 1, 9), (230, 510, 1, 10),
(231, 511, 1, 1), (231, 512, 1, 2), (231, 513, 1, 3), (231, 514, 1, 4), (231, 515, 1, 5),
(231, 516, 1, 6), (231, 517, 1, 7), (231, 518, 1, 8), (231, 519, 1, 9), (231, 520, 1, 10),
(232, 521, 1, 1), (232, 522, 1, 2),
(233, 523, 1, 1), (233, 524, 1, 2),
(234, 525, 1, 1), (234, 526, 1, 2),
(235, 527, 1, 1), (235, 528, 1, 2),
(236, 529, 1, 1), (236, 530, 1, 2),
(237, 531, 1, 1), (237, 532, 1, 2);

ALTER TABLE question_groups ALTER COLUMN id RESTART WITH 500;
ALTER TABLE questions ALTER COLUMN id RESTART WITH 600;
ALTER TABLE exams ALTER COLUMN id RESTART WITH 350;
ALTER TABLE exam_versions ALTER COLUMN id RESTART WITH 350;
ALTER TABLE exam_sections ALTER COLUMN id RESTART WITH 350;
