-- ============================================================================
-- V2__seed_pilot_content.sql
-- Pilot curated content (self-authored original educational content)
-- ============================================================================

-- Roles
INSERT INTO roles (code, name) VALUES ('LEARNER', 'Người học');
INSERT INTO roles (code, name) VALUES ('ADMIN', 'Quản trị viên');

-- Topics
INSERT INTO topics (id, code, name_vi, name_en) VALUES
(1, 'education', 'Giáo dục & Học tập', 'Education'),
(2, 'work', 'Công việc & Nghề nghiệp', 'Work'),
(3, 'hobbies', 'Sở thích & Giải trí', 'Hobbies'),
(4, 'travel', 'Du lịch & Di chuyển', 'Travel'),
(5, 'technology', 'Công nghệ', 'Technology'),
(6, 'health', 'Sức khỏe', 'Health'),
(7, 'environment', 'Môi trường', 'Environment'),
(8, 'shopping', 'Mua sắm', 'Shopping'),
(9, 'community', 'Cộng đồng & Đời sống', 'Community');

-- Rubrics (Internal 0-4 scale, clearly marked non-official)
INSERT INTO rubric_versions (code, skill, version_label, criteria_json, active) VALUES
('writing-v1.0', 'WRITING', '1.0',
 '[{"name":"Task Fulfilment","maxScore":4,"description":"Hoàn thành yêu cầu đề, đủ ý và đúng văn phong (thân mật/trang trọng)."},{"name":"Coherence & Cohesion","maxScore":4,"description":"Bố cục mạch lạc, liên kết ý rõ ràng."},{"name":"Vocabulary","maxScore":4,"description":"Dùng từ phù hợp ngữ cảnh, đa dạng ở mức B1/B2."},{"name":"Grammar","maxScore":4,"description":"Độ chính xác ngữ pháp, thì, hòa hợp chủ-vị và cấu trúc câu."}]',
 TRUE),
('speaking-v1.0', 'SPEAKING', '1.0',
 '[{"name":"Task Relevance","maxScore":4,"description":"Trả lời đúng trọng tâm câu hỏi và phát triển ý hợp lý."},{"name":"Coherence","maxScore":4,"description":"Trình bày rõ ràng, có trình tự ý kiến - lý do - ví dụ."},{"name":"Vocabulary","maxScore":4,"description":"Từ vựng tự nhiên, đúng chủ đề."},{"name":"Grammar","maxScore":4,"description":"Độ chính xác ngữ pháp trong bản chép lời (transcript). Không đánh giá phát âm/ngữ điệu từ transcript."}]',
 TRUE);

-- 5 Pilot Lessons (Grammar, Vocabulary, Reading, Writing, Speaking)
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes) VALUES
(1, 'GRAMMAR_VOCAB', 1, 'education', 'Hòa hợp Chủ ngữ - Động từ & Các thì cơ bản trong Aptis', 'B1', 'PUBLISHED',
 'Nắm vững cách chia động từ theo thì hiện tại đơn, hiện tại hoàn thành, quá khứ đơn và hòa hợp chủ-vị trong 25 câu Grammar.',
 '1. Xác định mốc thời gian trong câu (since, for, yesterday, usually).\n2. Tìm chủ ngữ chính (cẩn thận với cụm giới từ đi kèm như "The number of...", "Everyone...").\n3. Loại trừ đáp án sai thì hoặc sai số ít/số nhiều trước khi chọn.',
 '- Dùng "since" với khoảng thời gian (sai: since 3 years → đúng: for 3 years).\n- Chia động từ số nhiều cho "Everyone / Everybody / Each student".'),
(2, 'READING', 2, 'community', 'Chiến lược sắp xếp câu (Reading Part 2 - Cohesion)', 'B1', 'PUBLISHED',
 'Cách nhận biết mạch liên kết giữa các câu bằng đại từ, mạo từ xác định và trình tự thời gian để sắp xếp đoạn văn chính xác.',
 '1. Đọc kỹ câu mở đầu đã cho (câu 0).\n2. Tìm manh mối liên kết: đại từ (he, she, it, they, this), mạo từ (a → the), từ nối thời gian (first, then, after that, finally).\n3. Đọc lại toàn đoạn sau khi xếp để kiểm tra tính tự nhiên.',
 '- Xếp câu chứa "He/This/The event" lên trước khi đối tượng được giới thiệu.\n- Bỏ qua mốc thời gian rõ ràng trong đoạn.'),
(3, 'WRITING', 4, 'community', 'Phân biệt Email thân mật & Email trang trọng (Writing Part 4)', 'B1', 'PUBLISHED',
 'Cách điều chỉnh lời chào, từ vựng, cấu trúc câu và lời kết khi viết cho bạn bè (50 từ) so với người quản lý câu lạc bộ (120-150 từ).',
 '1. Email thân mật (cho bạn): Hi [Name], dùng viết tắt tự nhiên (I''m, can''t), chia sẻ cảm xúc và gợi ý ngắn gọn.\n2. Email trang trọng (cho quản lý): Dear Sir/Madam hoặc Dear Mr/Ms [Name], không viết tắt, nêu rõ mục đích thư, trình bày vấn đề + đề xuất lịch sự, kết bằng Yours sincerely/faithfully.',
 '- Dùng ngôn ngữ quá suồng sã ("Hey guy", "wanna") trong email trang trọng.\n- Quên trả lời một phần yêu cầu đề (ví dụ nêu phàn nàn nhưng quên đề xuất giải pháp).'),
(4, 'SPEAKING', 1, 'hobbies', 'Cấu trúc trả lời nhanh Part 1: Ý kiến → Lý do → Ví dụ', 'B1', 'PUBLISHED',
 'Giữ nhịp nói ổn định trong 30 giây cho các câu hỏi thông tin cá nhân mà không bị bí ý.',
 '1. Trả lời trực tiếp câu hỏi trong 1 câu.\n2. Đưa 1 lý do rõ ràng (because / since).\n3. Thêm 1 ví dụ cụ thể hoặc tần suất thực hiện và kết ngắn.',
 '- Chỉ trả lời 1 câu ngắn "Yes, I like reading" rồi im lặng.\n- Cố học thuộc đoạn văn dài không khớp câu hỏi thực tế.'),
(5, 'LISTENING', 1, 'travel', 'Nghe nhận diện thông tin chi tiết & tránh bẫy đổi ý (Distractors)', 'B1', 'PUBLISHED',
 'Kỹ năng gạch chân từ khóa trước khi nghe và chú ý các từ chuyển hướng (but, actually, instead) trong bài Listening.',
 '1. Đọc câu hỏi và các lựa chọn trước khi bấm phát audio.\n2. Nghe hết câu vì người nói thường nhắc đến 2-3 phương án trước khi chốt phương án cuối cùng.\n3. Kiểm tra lại số lượt nghe cho phép trong chế độ thi thử.',
 '- Chọn ngay phương án đầu tiên nghe thấy mà bỏ qua câu sửa lại phía sau ("Actually, let''s meet at 3:30 instead").');

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES
(1, 1, 'Hiện tại hoàn thành vs Quá khứ đơn', 'Dùng Quá khứ đơn khi có mốc thời gian cụ thể đã kết thúc (yesterday, last year, in 2022). Dùng Hiện tại hoàn thành cho hành động bắt đầu trong quá khứ và còn liên quan hiện tại (since, for, already, yet).', 'I have studied English for three years, and I took a practice test last week.'),
(1, 2, 'Hòa hợp Chủ ngữ - Động từ', 'Các đại từ bất định như everyone, somebody, each luôn đi với động từ số ít. Cụm "A number of + N(số nhiều)" đi với động từ số nhiều, còn "The number of + N(số nhiều)" đi với động từ số ít.', 'Everyone in our study group wants to reach B1.'),
(2, 1, 'Dấu hiệu liên kết đại từ & mạo từ', 'Một danh từ xuất hiện lần đầu thường đi với "a/an"; lần nhắc lại tiếp theo dùng "the" hoặc đại từ thay thế (it, they, this).', 'A new library opened last month. The building has three quiet study floors.'),
(3, 1, 'Khung Email trang trọng (120–150 từ)', 'Mở đầu nêu rõ lý do viết thư (I am writing regarding...), thân bài nêu 2 ý chính (phản hồi + đề xuất), kết thư lịch sự (I look forward to hearing from you. Yours sincerely, ...).', 'Dear Club Manager, I am writing to express my concern about the recent schedule change.'),
(4, 1, 'Công thức 3 bước cho Part 1', 'Bước 1: Nêu thói quen/ý kiến. Bước 2: Giải thích vì sao. Bước 3: Cho ví dụ gần đây.', 'In my free time, I usually go jogging in the park because it helps me reduce stress after class. For example, I ran for thirty minutes yesterday evening.'),
(5, 1, 'Nhận diện bẫy thông tin trong Listening', 'Khi nghe giờ hẹn, giá tiền hoặc địa điểm, hãy cảnh giác các từ nối như "however", "actually", "sorry, I meant..." vì đáp án đúng thường nằm ngay sau đó.', 'We planned to leave at 8:00, but actually the bus leaves at 8:30.');

-- Templates (Khung sườn & Bài mẫu B1/B2)
INSERT INTO templates (id, skill, part_number, purpose, estimated_level, title, status) VALUES
(1, 'SPEAKING', 1, 'Trả lời câu hỏi sở thích / thói quen cá nhân', 'B1', 'Khung trả lời Part 1: Ý kiến → Lý do → Ví dụ → Kết', 'PUBLISHED'),
(2, 'SPEAKING', 2, 'Mô tả ảnh và liên hệ bản thân', 'B1', 'Khung mô tả ảnh Part 2: Toàn cảnh → Chi tiết → Cảm nhận', 'PUBLISHED'),
(3, 'WRITING', 4, 'Viết email thân mật cho bạn bè cùng câu lạc bộ', 'B1', 'Email thân mật (Informal Email ~50 từ)', 'PUBLISHED'),
(4, 'WRITING', 4, 'Viết email trang trọng cho người quản lý / ban tổ chức', 'B2', 'Email trang trọng (Formal Email 120–150 từ)', 'PUBLISHED');

INSERT INTO template_versions (template_id, version_number, structure_vi, fill_in_frames_en, sample_en, mistakes_to_avoid_vi, personalization_tip_vi) VALUES
(1, 1,
 '1. Trả lời trực tiếp (thói quen/ý kiến)\n2. Lý do chính\n3. Ví dụ cụ thể\n4. Lợi ích/kết ngắn',
 'In my free time, I usually [activity] because [reason]. For example, [specific example]. Overall, it helps me [benefit].',
 'In my free time, I usually cook simple meals with my friends because it is relaxing and cheaper than eating out. For example, last Sunday we made vegetable soup together. Overall, it helps me unwind after a busy week.',
 'Không học thuộc một ví dụ cố định cho mọi câu hỏi; luôn thay đổi chi tiết khớp đúng câu hỏi.',
 'Thay [activity] bằng hoạt động thật của bạn để khi bị hỏi tiếp vẫn nói tự nhiên.'),
(2, 1,
 '1. Giới thiệu bức ảnh cho thấy điều gì\n2. Mô tả người/vật ở trung tâm và hậu cảnh\n3. Suy đoán nhẹ về cảm xúc hoặc hoạt động',
 'In this picture, I can see [main subject] in [place]. In the foreground, [person/object] is [action]. In the background, there are [details]. It looks like they are feeling [emotion].',
 'In this picture, I can see a small group of students studying in a bright library. In the foreground, two women are discussing notes on a laptop. In the background, there are tall bookshelves. It looks like they are focused and enjoying their teamwork.',
 'Tránh liệt kê rời rạc từng đồ vật không có liên kết; dùng thì hiện tại tiếp diễn cho hành động trong ảnh.',
 'Chỉ suy đoán bằng "It looks like / They seem to be" thay vì khẳng định chắc chắn.'),
(3, 1,
 '1. Lời chào thân mật\n2. Nêu tin tức/tình huống ngắn gọn\n3. Cảm nghĩ + đề xuất cùng bạn\n4. Kết thư thân thiện',
 'Hi [Friend''s Name],\nHave you heard about [news/change]? I''m a bit [feeling] because [reason]. What do you think if we [suggestion]? Let me know soon!\nBest,\n[Your Name]',
 'Hi Minh,\nHave you heard that our book club is moving to Friday evenings? I''m a bit disappointed because I have an extra class then. What do you think if we suggest Saturday mornings to the organiser? Let me know soon!\nBest,\nLan Anh',
 'Không dùng "Yours faithfully" cho bạn thân; giữ độ dài gọn khoảng 45–60 từ.',
 'Dùng tên bạn cụ thể và lý do phù hợp tình huống đề cho.'),
(4, 1,
 '1. Lời chào trang trọng\n2. Mở đầu nêu rõ mục đích viết thư\n3. Trình bày vấn đề/ý kiến lịch sự\n4. Đề xuất giải pháp cụ thể\n5. Lời cảm ơn & kết thư phù hợp cách xưng hô',
 'Dear [Name/Title],\nI am writing to [purpose, e.g., share my feedback regarding...]. While I appreciate [positive point], I am concerned that [issue and impact]. I would like to suggest [practical solution], as this would [benefit].\nThank you for your consideration. I look forward to your reply.\nYours sincerely,\n[Your Full Name]',
 'Dear Ms Nguyen,\nI am writing to share my feedback regarding the recent change to our English club meeting time. While I appreciate the club''s effort to book a larger room, I am concerned that Friday evenings are inconvenient for many university students who have evening classes. I would like to suggest holding the session on Saturday mornings instead, as this would allow more regular members to attend consistently.\nThank you for your consideration. I look forward to your reply.\nYours sincerely,\nLan Anh Tran',
 'Nếu mở đầu bằng "Dear Sir or Madam" thì kết bằng "Yours faithfully"; nếu có tên riêng ("Dear Ms Nguyen") thì kết bằng "Yours sincerely". Tránh viết tắt (don''t, can''t).',
 'Đọc kỹ đề xem cần nêu những ý nào (phản hồi, cảm xúc, đề xuất) để không bỏ sót ý.');

-- Pilot Vocabulary Entries (multi-sense, multi-topic, synonyms/antonyms with caution notes)
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status) VALUES
(1, 'improve', 'verb', '/ɪmˈpruːv/', 'B1', 'PUBLISHED'),
(2, 'bank', 'noun', '/bæŋk/', 'B1', 'PUBLISHED'),
(3, 'convenient', 'adjective', '/kənˈviː.ni.ənt/', 'B1', 'PUBLISHED'),
(4, 'deadline', 'noun', '/ˈded.laɪn/', 'B1', 'PUBLISHED'),
(5, 'commute', 'verb', '/kəˈmjuːt/', 'B2', 'PUBLISHED'),
(6, 'sustainable', 'adjective', '/səˈsteɪ.nə.bəl/', 'B2', 'PUBLISHED'),
(7, 'reliable', 'adjective', '/rɪˈlaɪ.ə.bəl/', 'B1', 'PUBLISHED'),
(8, 'recommend', 'verb', '/ˌrek.əˈmend/', 'B1', 'PUBLISHED'),
(9, 'schedule', 'noun', '/ˈʃed.juːl/', 'B1', 'PUBLISHED'),
(10, 'benefit', 'noun', '/ˈben.ɪ.fɪt/', 'B1', 'PUBLISHED');

INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES
(1, 1, 'cải thiện, làm tốt hơn', 'Kỹ năng, chất lượng, sức khỏe', 'I want to improve my speaking skills before the test.', 'improve skills, improve quality, steadily improve'),
(2, 1, 'ngân hàng', 'Tài chính, giao dịch tiền bạc', 'She went to the bank to open a savings account.', 'bank account, local bank, bank transfer'),
(2, 2, 'bờ sông, bờ hồ', 'Địa lý, thiên nhiên', 'We had a quiet picnic on the river bank.', 'river bank, grassy bank'),
(3, 1, 'thuận tiện, tiện lợi', 'Thời gian, địa điểm, dịch vụ', 'Online classes are convenient for students who live far away.', 'convenient time, convenient location'),
(4, 1, 'hạn chót', 'Học tập, công việc', 'We need to submit the group report before the Friday deadline.', 'meet a deadline, tight deadline, miss a deadline'),
(5, 1, 'đi lại hằng ngày giữa nhà và nơi làm/học', 'Di chuyển, công việc', 'He commutes to the city centre by bus every morning.', 'commute to work, daily commute'),
(6, 1, 'bền vững, thân thiện lâu dài với môi trường', 'Môi trường, phát triển', 'Using public transport is a more sustainable choice.', 'sustainable energy, sustainable lifestyle'),
(7, 1, 'đáng tin cậy', 'Con người, thông tin, dịch vụ', 'Public buses here are generally reliable and on time.', 'reliable source, reliable friend'),
(8, 1, 'gợi ý, đề xuất, giới thiệu', 'Giao tiếp, viết email', 'I strongly recommend visiting the local museum.', 'strongly recommend, recommend + V-ing'),
(9, 1, 'lịch trình, thời gian biểu', 'Học tập, công việc, di chuyển', 'Our study schedule is quite busy this month.', 'tight schedule, on schedule, change the schedule'),
(10, 1, 'lợi ích, điều có ích', 'Đời sống, sức khỏe, học tập', 'Regular exercise brings many long-term health benefits.', 'health benefits, mutual benefit');

INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES
(1, 1), (1, 2),
(2, 2), (2, 7), (2, 9),
(3, 4), (3, 5), (3, 8),
(4, 1), (4, 2),
(5, 2), (5, 4),
(6, 7), (6, 9),
(7, 2), (7, 5),
(8, 3), (8, 4), (8, 9),
(9, 1), (9, 2), (9, 4),
(10, 1), (10, 6);

INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES
(1, 'SYNONYM', 'develop', 'Tùy ngữ cảnh: "develop" thiên về phát triển mới hoặc mở rộng dần.'),
(1, 'ANTONYM', 'worsen', 'Chỉ dùng cho tình trạng xấu đi, không thay thế máy móc trong mọi cấu trúc.'),
(3, 'SYNONYM', 'handy', '"Handy" mang sắc thái thân mật hơn, không nên dùng trong email trang trọng.'),
(3, 'ANTONYM', 'inconvenient', 'Trái nghĩa trực tiếp trong ngữ cảnh lịch trình/địa điểm.'),
(7, 'SYNONYM', 'dependable', 'Thường dùng cho con người hoặc dịch vụ ổn định.'),
(7, 'ANTONYM', 'unreliable', 'Trái nghĩa trực tiếp.');

-- ============================================================================
-- Question Groups & Questions (Pilot Bank across all 5 skills)
-- ============================================================================

-- Group 1: Reading Part 1 (Short text gap fill)
INSERT INTO question_groups (id, skill, part_number, title, passage_text, estimated_level, status) VALUES
(1, 'READING', 1, 'Reading Part 1: Email về chuyến dã ngoại cuối tuần',
 'Hi Mai,\nThanks for your message. I am excited about our picnic this Sunday. The weather forecast says it will be [1] ______ in the morning, so we should start early. Please [2] ______ some fresh fruit if you have time. We will meet at the park gate at 8:30.\nSee you soon,\nNam',
 'B1', 'PUBLISHED');

-- Group 2: Reading Part 2 (Sentence Ordering)
INSERT INTO question_groups (id, skill, part_number, title, passage_text, estimated_level, status) VALUES
(2, 'READING', 2, 'Reading Part 2: Câu chuyện về buổi học nhóm đầu tiên',
 'Câu mở đầu (cố định): 0. Last September, six university friends decided to form an English study group.',
 'B1', 'PUBLISHED');

-- Group 3: Reading Part 4 (Long text heading matching)
INSERT INTO question_groups (id, skill, part_number, title, passage_text, estimated_level, status) VALUES
(3, 'READING', 4, 'Reading Part 4: Ghép tiêu đề cho bài đọc về Thư viện cộng đồng',
 'Paragraph A: Twenty years ago, small neighbourhood libraries mainly lent paper books and required complete silence. Today, many of them have redesigned their spaces with group tables, power sockets, and free Wi-Fi.\n\nParagraph B: However, running a modern space is expensive. Several local councils have reduced funding, forcing librarians to look for volunteers and community donations to keep evening hours open.\n\nParagraph C: Despite financial pressure, visitor numbers are rising among students and remote workers who need a calm, affordable place to focus without buying expensive coffee every day.',
 'B2', 'PUBLISHED');

-- Group 4: Listening Part 1 (Transcript hidden in EXAM mode, configurable max plays)
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_transcript, max_plays_exam, estimated_level, status) VALUES
(4, 'LISTENING', 1, 'Listening Part 1: Thay đổi giờ họp câu lạc bộ',
 'Nghe đoạn hội thoại ngắn giữa hai sinh viên về lịch họp nhóm tiếng Anh và chọn đáp án đúng.',
 'Nam: Hi Linh, are we still meeting at 2:00 PM in Room 204?\nLinh: Actually, Room 204 is booked for a seminar. Let''s meet at 3:30 PM in the library study room instead.\nNam: Got it, 3:30 in the library. I''ll bring the vocabulary flashcards.',
 2, 'B1', 'PUBLISHED');

-- Questions: Grammar & Vocabulary (1..6)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(1, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'She ______ English at this centre since 2024.', NULL, 'B1', 'education', 'PUBLISHED'),
(2, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Everyone in the study group ______ ready for the practice session.', NULL, 'B1', 'education', 'PUBLISHED'),
(3, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'If it ______ tomorrow, we will study online instead of going to the library.', NULL, 'B1', 'environment', 'PUBLISHED'),
(4, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', 'Choose the best word to complete the sentence: Public transport is a more ______ option for daily travel.', NULL, 'B2', 'environment', 'PUBLISHED'),
(5, NULL, 'GRAMMAR_VOCAB', 2, 'MATCHING', 'Ghép mỗi từ tiếng Anh với từ đồng nghĩa gần nhất theo ngữ cảnh học tập/đời sống.',
 '{"leftItems":[{"id":"L1","text":"improve"},{"id":"L2","text":"reliable"},{"id":"L3","text":"convenient"}],"rightItems":[{"id":"R1","text":"dependable"},{"id":"R2","text":"develop"},{"id":"R3","text":"practical"}]}',
 'B1', 'education', 'PUBLISHED'),
(6, NULL, 'GRAMMAR_VOCAB', 2, 'FILL_BLANK', 'Điền một từ thích hợp (gợi ý: bắt đầu bằng chữ d, nghĩa là hạn chót): We must finish the essay before the Friday ______.',
 '{"hint":"danh từ, số ít"}', 'B1', 'work', 'PUBLISHED');

-- Questions: Reading (7..10)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(7, 1, 'READING', 1, 'MCQ', 'Chọn từ phù hợp cho chỗ trống [1] trong email.', NULL, 'B1', 'hobbies', 'PUBLISHED'),
(8, 1, 'READING', 1, 'MCQ', 'Chọn từ phù hợp cho chỗ trống [2] trong email.', NULL, 'B1', 'hobbies', 'PUBLISHED'),
(9, 2, 'READING', 2, 'ORDERING', 'Sắp xếp 4 câu sau theo thứ tự hợp lý tiếp theo câu mở đầu (0):',
 '{"items":[{"id":"S1","text":"After a few weeks, they noticed that practising speaking together reduced their nervousness."},{"id":"S2","text":"At their first meeting, each member shared their target level and weekly schedule."},{"id":"S3","text":"Finally, they set a plan to take a timed practice test at the end of the semester."},{"id":"S4","text":"Based on those schedules, they agreed to meet every Tuesday evening."}]}',
 'B1', 'education', 'PUBLISHED'),
(10, 3, 'READING', 4, 'MATCHING', 'Ghép từng đoạn văn (A, B, C) với tiêu đề phù hợp nhất:',
 '{"leftItems":[{"id":"A","text":"Paragraph A"},{"id":"B","text":"Paragraph B"},{"id":"C","text":"Paragraph C"}],"rightItems":[{"id":"H1","text":"Budget challenges and community support"},{"id":"H2","text":"How library spaces have changed"},{"id":"H3","text":"Why more people are returning to libraries"}]}',
 'B2', 'community', 'PUBLISHED');

-- Questions: Listening (11..12)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES
(11, 4, 'LISTENING', 1, 'MCQ', 'What time will Nam and Linh meet?', NULL, 'B1', 'education', 'PUBLISHED'),
(12, 4, 'LISTENING', 1, 'MCQ', 'Where will they meet?', NULL, 'B1', 'education', 'PUBLISHED');

-- Questions: Writing (13..14)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES
(13, NULL, 'WRITING', 3, 'WRITING',
 'You are a member of an English Study Club chat room. Answer all three questions from another member (30–40 words each):\n1. Why did you join the English club?\n2. What is the most difficult skill for you and why?\n3. What kind of club activity would you like to try next month?',
 '{"recommendedWords":"30-40 words per question"}', 'B1', 'education', 80, 150, 'PUBLISHED'),
(14, NULL, 'WRITING', 4, 'WRITING',
 'You received an email from your English club manager announcing that weekend practice sessions will be moved to late Friday nights.\nTask 1 (Informal email to a friend, ~50 words): Tell your friend how you feel about this change and what you think you should do.\nTask 2 (Formal email to the club manager, 120–150 words): Express your concern politely and suggest an alternative schedule.',
 '{"recommendedWords":"Task 1: ~50 words; Task 2: 120-150 words"}', 'B2', 'community', 150, 230, 'PUBLISHED');

-- Questions: Speaking (15..16)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES
(15, NULL, 'SPEAKING', 1, 'SPEAKING',
 'Part 1 - Personal Information (30 seconds): Please tell me about what you usually do in your free time and why you enjoy it.',
 '{"partDescription":"Trả lời thông tin cá nhân - 30 giây"}', 'B1', 'hobbies', 10, 30, 'PUBLISHED'),
(16, NULL, 'SPEAKING', 4, 'SPEAKING',
 'Part 4 - Abstract Topic (60s preparation, 120s speaking): Tell me about a time when you had to learn something new with a group. How did you feel about working together? Do you think group study is better than studying alone?',
 '{"partDescription":"Chủ đề trừu tượng - 60s chuẩn bị, 120s nói"}', 'B2', 'education', 60, 120, 'PUBLISHED');

-- Options for MCQ questions
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES
(1, 'A', 'studies', 1), (1, 'B', 'has studied', 2), (1, 'C', 'studied', 3),
(2, 'A', 'is', 1), (2, 'B', 'are', 2), (2, 'C', 'were', 3),
(3, 'A', 'rained', 1), (3, 'B', 'will rain', 2), (3, 'C', 'rains', 3),
(4, 'A', 'sustainable', 1), (4, 'B', 'fragile', 2), (4, 'C', 'temporary', 3),
(7, 'A', 'sunny', 1), (7, 'B', 'heavy', 2), (7, 'C', 'crowded', 3),
(8, 'A', 'bring', 1), (8, 'B', 'lend', 2), (8, 'C', 'borrow', 3),
(11, 'A', '2:00 PM', 1), (11, 'B', '3:00 PM', 2), (11, 'C', '3:30 PM', 3),
(12, 'A', 'Room 204', 1), (12, 'B', 'The library study room', 2), (12, 'C', 'The café', 3);

-- Answer Keys (NEVER returned to client before attempt submission)
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES
(1, '{"optionKey":"B"}', FALSE),
(2, '{"optionKey":"A"}', FALSE),
(3, '{"optionKey":"C"}', FALSE),
(4, '{"optionKey":"A"}', FALSE),
(5, '{"pairs":{"L1":"R2","L2":"R1","L3":"R3"}}', FALSE),
(6, '{"accepted":["deadline"]}', FALSE),
(7, '{"optionKey":"A"}', FALSE),
(8, '{"optionKey":"A"}', FALSE),
(9, '{"order":["S2","S4","S1","S3"]}', FALSE),
(10, '{"pairs":{"A":"H2","B":"H1","C":"H3"}}', FALSE),
(11, '{"optionKey":"C"}', FALSE),
(12, '{"optionKey":"B"}', FALSE);

-- Explanations
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi, vocab_highlights_json) VALUES
(1, 'Dùng thì Hiện tại hoàn thành ("has studied") với mốc "since 2024" để chỉ hành động bắt đầu trong quá khứ và còn tiếp diễn.', '"studies" là hiện tại đơn; "studied" dùng cho quá khứ đã chấm dứt.', '["since 2024"]'),
(2, '"Everyone" là đại từ bất định luôn chia động từ số ít → "is".', '"are" và "were" đều chia số nhiều.', '["Everyone"]'),
(3, 'Câu điều kiện loại 1: If + Hiện tại đơn ("rains"), S + will + V.', 'Không dùng "will" trong mệnh đề If của câu điều kiện loại 1.', '["instead of"]'),
(4, '"sustainable" (bền vững) phù hợp nhất với ngữ cảnh giao thông công cộng thân thiện môi trường.', '"fragile" (dễ vỡ), "temporary" (tạm thời) không hợp nghĩa.', '["sustainable","daily travel"]'),
(5, 'improve ≈ develop (phát triển/cải thiện); reliable ≈ dependable (đáng tin cậy); convenient ≈ practical (tiện lợi/thiết thực).', 'Chú ý sắc thái ngữ cảnh khi thay thế từ đồng nghĩa.', '["improve","reliable","convenient"]'),
(6, '"deadline" là danh từ chỉ hạn chót nộp bài/công việc.', 'Các cụm phổ biến: meet a deadline, miss a deadline.', '["deadline"]'),
(7, 'Dự báo thời tiết (weather forecast) buổi sáng đẹp/nắng → "sunny".', '"heavy" thường đi với rain; "crowded" mô tả nơi đông người.', '["weather forecast"]'),
(8, '"bring some fresh fruit" = mang theo ít trái cây tươi.', '"borrow" là mượn, "lend" là cho mượn.', '["bring"]'),
(9, 'Thứ tự liên kết: S2 (buổi họp đầu tiên chia sẻ lịch) → S4 ("Based on those schedules" liên kết trực tiếp với "weekly schedule") → S1 ("After a few weeks") → S3 ("Finally").', 'Chú ý cụm "those schedules" phải đứng ngay sau câu giới thiệu "weekly schedule".', '["nervousness","semester"]'),
(10, 'Đoạn A nói về sự thay đổi không gian thư viện (H2); Đoạn B nói về cắt giảm ngân sách và tình nguyện viên (H1); Đoạn C giải thích lý do lượng người đến tăng trở lại (H3).', 'Đọc câu chủ đề và từ khóa lặp lại ở mỗi đoạn.', '["funding","affordable"]'),
(11, 'Ban đầu Nam hỏi 2:00 PM nhưng Linh đổi sang 3:30 PM ("Let''s meet at 3:30 PM... instead").', '2:00 PM là bẫy thông tin cũ.', '["instead","seminar"]'),
(12, 'Phòng 204 đã bị đặt trước nên họ đổi sang "the library study room".', 'Room 204 là phương án bị loại.', '["booked"]'),
(13, 'Đảm bảo trả lời đủ cả 3 câu hỏi, giữ độ dài khoảng 30–40 từ mỗi câu, có lý do rõ ràng.', 'Tránh viết quá ngắn 1 dòng hoặc lạc đề.', '["study club","skill"]'),
(14, 'Phân biệt rõ văn phong: Email 1 thân mật cho bạn; Email 2 trang trọng cho quản lý (không viết tắt, có lời đề xuất lịch sự).', 'Chú ý lời kết phù hợp với lời chào.', '["inconvenient","alternative"]'),
(15, 'Áp dụng công thức Ý kiến → Lý do → Ví dụ trong 30 giây.', 'Không chỉ trả lời 1 câu rồi dừng.', '["free time","unwind"]'),
(16, 'Tận dụng 60 giây chuẩn bị để gạch 3 ý cho 3 câu hỏi nhỏ trong đề, nói mạch lạc 1.5–2 phút.', 'Chú ý chuyển thì hợp lý (quá khứ cho trải nghiệm, hiện tại cho quan điểm).', '["group study","teamwork"]');

-- ============================================================================
-- Pilot Exams & Versions (Part-practice exams, clearly labelled)
-- ============================================================================
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES
(1, 'GV-PILOT-01', 'Luyện tập Grammar & Vocabulary (Bộ mẫu Pilot)', 'Bộ câu hỏi mẫu gồm trắc nghiệm ngữ pháp, từ vựng, ghép đồng nghĩa và điền từ theo ngữ cảnh.', 'GRAMMAR_VOCAB', 'PART_PRACTICE', 'B1', 15, FALSE, 'Đề luyện từng phần (Mô phỏng tham khảo)', 'PUBLISHED'),
(2, 'RD-PILOT-01', 'Luyện tập Reading tổng hợp (Part 1, 2 & 4)', 'Thực hành điền từ đoạn ngắn, sắp xếp câu bằng nút/kéo thả và ghép tiêu đề đoạn văn dài.', 'READING', 'PART_PRACTICE', 'B1', 20, FALSE, 'Đề luyện từng phần (Mô phỏng tham khảo)', 'PUBLISHED'),
(3, 'LS-PILOT-01', 'Luyện tập Listening Part 1 (Nhận diện thông tin)', 'Luyện nghe nhận diện thông tin chi tiết và tránh bẫy đổi ý; có cấu hình giới hạn lượt nghe ở chế độ thi.', 'LISTENING', 'PART_PRACTICE', 'B1', 10, FALSE, 'Đề luyện từng phần (Mô phỏng tham khảo)', 'PUBLISHED'),
(4, 'WR-PILOT-01', 'Luyện tập Writing Part 3 & Part 4 (Chấm AI)', 'Thực hành trả lời chat câu lạc bộ và viết cặp email thân mật / trang trọng với phản hồi AI theo rubric nội bộ.', 'WRITING', 'PART_PRACTICE', 'B1', 30, FALSE, 'Đề luyện từng phần (Mô phỏng tham khảo)', 'PUBLISHED'),
(5, 'SP-PILOT-01', 'Luyện tập Speaking Part 1 & Part 4 (Ghi âm & AI)', 'Ghi âm trực tiếp trên trình duyệt, phiên âm STT và nhận xét nội dung (không chấm phát âm từ transcript).', 'SPEAKING', 'PART_PRACTICE', 'B1', 10, FALSE, 'Đề luyện từng phần (Mô phỏng tham khảo)', 'PUBLISHED');

INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES
(1, 1, 1, '{"allowBackNavigation":true,"showTimer":true,"formatNote":"Mô phỏng tham khảo"}', TRUE),
(2, 2, 1, '{"allowBackNavigation":true,"showTimer":true,"formatNote":"Mô phỏng tham khảo"}', TRUE),
(3, 3, 1, '{"allowBackNavigation":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE),
(4, 4, 1, '{"allowBackNavigation":true,"showWordCount":true,"autosaveSeconds":15}', TRUE),
(5, 5, 1, '{"allowBackNavigation":false,"requireMicCheck":true}', TRUE);

INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES
(1, 1, 1, 'Phần 1: Grammar & Vocabulary', 'Chọn đáp án đúng, ghép cặp hoặc điền từ phù hợp vào chỗ trống.', 15, TRUE, 1),
(2, 2, 1, 'Phần 1: Điền từ văn bản ngắn', 'Chọn từ phù hợp nhất cho mỗi chỗ trống trong email.', 5, TRUE, 1),
(3, 2, 2, 'Phần 2: Sắp xếp câu', 'Sắp xếp các câu theo đúng mạch liên kết sau câu mở đầu.', 7, TRUE, 2),
(4, 2, 4, 'Phần 4: Ghép tiêu đề', 'Đọc nhanh từng đoạn và chọn tiêu đề phù hợp nhất.', 8, TRUE, 3),
(5, 3, 1, 'Phần 1: Nghe hội thoại ngắn', 'Nghe đoạn ghi âm và chọn đáp án đúng. Chế độ thi giới hạn 2 lượt nghe và ẩn transcript.', 10, TRUE, 1),
(6, 4, 3, 'Phần 3 & 4: Viết câu lạc bộ & Email', 'Đọc kỹ yêu cầu từng bài, chú ý số từ gợi ý và văn phong.', 30, TRUE, 1),
(7, 5, 1, 'Phần 1 & 4: Ghi âm bài nói', 'Kiểm tra microphone trước khi bắt đầu. Hệ thống giữ bản ghi đến khi tải lên thành công.', 10, FALSE, 1);

INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES
(1, 1, 1, 1), (1, 2, 1, 2), (1, 3, 1, 3), (1, 4, 1, 4), (1, 5, 1, 5), (1, 6, 1, 6),
(2, 7, 1, 1), (2, 8, 1, 2),
(3, 9, 1, 1),
(4, 10, 1, 1),
(5, 11, 1, 1), (5, 12, 1, 2),
(6, 13, 1, 1), (6, 14, 1, 2),
(7, 15, 1, 1), (7, 16, 1, 2);

-- Reset identity sequences so subsequent inserts do not collide with explicit IDs (PostgreSQL & H2 compatible)
ALTER TABLE topics ALTER COLUMN id RESTART WITH 100;
ALTER TABLE lessons ALTER COLUMN id RESTART WITH 100;
ALTER TABLE templates ALTER COLUMN id RESTART WITH 100;
ALTER TABLE vocabulary_entries ALTER COLUMN id RESTART WITH 100;
ALTER TABLE question_groups ALTER COLUMN id RESTART WITH 100;
ALTER TABLE questions ALTER COLUMN id RESTART WITH 100;
ALTER TABLE exams ALTER COLUMN id RESTART WITH 100;
ALTER TABLE exam_versions ALTER COLUMN id RESTART WITH 100;
ALTER TABLE exam_sections ALTER COLUMN id RESTART WITH 100;
