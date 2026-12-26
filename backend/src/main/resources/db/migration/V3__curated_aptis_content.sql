-- ============================================================================
-- V3__curated_aptis_content.sql
-- Full Aptis ESOL General (B1-B2) curriculum synthesized from Drive materials:
-- 12 Topics, 14 Lessons, 6 Templates, 60 Vocabulary Entries, 11 Practice Exams
-- covering Grammar/Vocab, Reading (P1-P4), Listening (P1-P4), Writing (P1-P4), Speaking (P1-P4)
-- ============================================================================

-- 1. Complete 12 Aptis Topics
INSERT INTO topics (id, code, name_vi, name_en) VALUES
(10, 'food', 'Ẩm thực', 'Food'),
(11, 'family', 'Gia đình, Cảm xúc & Tính cách', 'Family, Feelings & Character'),
(12, 'housing', 'Nhà ở & Đời sống đô thị', 'Housing & City Life');

-- 2. 14 Curated Lessons & Sections
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (201, 'GRAMMAR_VOCAB', 1, 'education', 'Quy trình 30 giây & Hệ thống 12 thì + 5 bẫy kinh điển', 'B1', 'PUBLISHED', 'Nắm quy trình 4 bước xử lý câu Grammar trong 30 giây, bảng tổng hợp 12 thì và 5 bẫy thường gặp nhất trong Aptis.', '1. Đọc trọn câu, không chỉ nhìn chỗ trống.
2. Tìm tín hiệu thời gian (yesterday, since, by the time), từ nối, giới từ.
3. Loại phương án sai cấu trúc rõ ràng.
4. Áp dụng 5 key bẫy thì trước khi chọn.', '- Dùng Hiện tại hoàn thành khi có mốc quá khứ rõ (yesterday, ago, in 2019).
- Dùng ''will'' ngay trong mệnh đề thời gian/điều kiện (when, as soon as, before, if, unless).
- Chia tiếp diễn với động từ trạng thái (know, believe, want, seem).', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (201, 1, 'Quy trình 4 bước làm Grammar trong 30 giây', 'Bước 1: Đọc cả câu để hiểu ngữ cảnh.
Bước 2: Gạch chân tín hiệu (mốc thời gian, chủ ngữ số ít/nhiều, từ nối).
Bước 3: Loại các phương án thiếu trợ động từ hoặc sai dạng từ.
Bước 4: Chọn phương án khớp key ngữ pháp và kiểm tra lại độ tự nhiên.', 'By the time we arrived at the station, the train had already left.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (201, 2, '5 key bẫy thì bắt buộc nhớ', '1) Có mốc quá khứ (yesterday, last year, in 2019) -> Quá khứ đơn.
2) since + mốc, for + khoảng thời gian -> thì Hoàn thành.
3) Mệnh đề when/as soon as/if/until về tương lai -> dùng Hiện tại đơn, KHÔNG dùng will.
4) Động từ trạng thái (know, love, belong, understand) không chia tiếp diễn.
5) by + mốc tương lai / by the time -> tìm Hoàn thành (will have V3 hoặc had V3).', 'I will call you as soon as I arrive (KHÔNG dùng will arrive).');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (202, 'GRAMMAR_VOCAB', 1, 'work', 'Danh từ không đếm được, Lượng từ, Mạo từ & Giới từ đi kèm', 'B1', 'PUBLISHED', 'Phân biệt danh từ không đếm được hay bẫy trong Aptis, cách dùng few/a few, mạo từ a/an/the và cụm giới từ cố định.', '1. Thuộc nhóm danh từ không đếm được: information, advice, furniture, luggage, news, equipment, traffic, research.
2. Dùng at + giờ/điểm, in + tháng/năm/không gian kín, on + thứ/ngày/bề mặt.
3. Học giới từ theo cụm động từ/tính từ (good at, interested in, depend on, apologise for).', '- Thêm ''s'' vào informations, advices, furnitures, luggages.
- Nhầm ''a few'' (có một ít - tích cực) với ''few'' (rất ít - tiêu cực).
- Dùng ''depend of'' thay vì ''depend on'', ''discuss about'' thay vì ''discuss''.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (202, 1, 'Danh từ không đếm được & Từ chỉ lượng', 'Các từ như advice, information, furniture, luggage, news luôn chia động từ số ít và không thêm -s. Muốn đếm dùng ''a piece of advice'', ''an item of furniture''.
Với đếm được số nhiều: many, (a) few, several. Với không đếm được: much, (a) little.', 'She gave me a useful piece of advice about the interview.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (202, 2, 'Cụm giới từ cốt lõi trong đề Aptis', 'at: good at, surprised at, arrive at (nơi nhỏ)
in: interested in, succeed in, arrive in (thành phố/quốc gia)
of: afraid of, proud of, fond of, capable of
on: depend on, rely on, keen on, concentrate on
for: apologise for, responsible for, suitable for
to: look forward to + V-ing, prefer A to B, similar to.', 'I am really looking forward to meeting the new team on Monday morning.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (203, 'GRAMMAR_VOCAB', 1, 'community', 'Modal Verbs, Câu điều kiện (0–3, Hỗn hợp), Wish & Unless', 'B2', 'PUBLISHED', 'Phân biệt sắc thái bắt buộc/cấm/suy đoán của Modal verbs và làm chủ 4 loại câu điều kiện, wish, unless.', '1. Phân biệt mustn''t (cấm tuyệt đối) và don''t have to (không cần thiết).
2. Suy đoán quá khứ: should have V3 (đáng lẽ nên), must have V3 (chắc hẳn đã), can''t have V3 (chắc chắn không).
3. Sau If và Unless không dùng will/would; sau Unless không dùng phủ định not.', '- Nhầm ''mustn''t'' với ''don''t have to''.
- Dùng ''Unless you don''t hurry'' (sai vì unless đã mang nghĩa if not).
- Dùng ''will'' trong mệnh đề If.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (203, 1, 'Động từ khuyết thiếu (Modals) hiện tại & quá khứ', 'Hiện tại: must/have to (bắt buộc), mustn''t (cấm), don''t have to (không cần), must be (chắc chắn đúng), can''t be (chắc chắn sai).
Quá khứ: should have + V3 (tiếc nuối/đáng lẽ nên), must have + V3 (suy đoán chắc chắn trong quá khứ).', 'You don''t have to pay today; you can pay next week. / You should have told me earlier.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (203, 2, 'Câu điều kiện, Wish & Đảo ngữ điều kiện', 'Loại 1: If + HTĐ, will + V. Loại 2: If + QKĐ (were), would + V. Loại 3: If + had V3, would have V3.
Wish + QKĐ (ước hiện tại), Wish + had V3 (tiếc quá khứ).
Đảo ngữ B2: Had I known (= If I had known), Were I you, Should you need help.', 'Had I known about the traffic jam, I would have left thirty minutes earlier.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (204, 'GRAMMAR_VOCAB', 1, 'technology', 'Câu Chủ động & Bị động: Công thức, 9 dạng đặc biệt & Bẫy nội động từ', 'B2', 'PUBLISHED', 'Làm chủ công thức be + V3 qua mọi thì, 9 dạng bị động đặc biệt (causative, reporting verbs, phrasal verbs) và nhận diện nội động từ.', '1. Xác định chủ ngữ là người làm hay đối tượng chịu tác động.
2. Nếu sau chỗ trống có tân ngữ trực tiếp -> ưu tiên Chủ động; nếu có ''by'' hoặc không có tân ngữ -> ưu tiên Bị động.
3. Kiểm tra nội động từ (happen, occur, arrive, die, seem) -> TUYỆT ĐỐI không chia bị động.', '- Chia bị động cho nội động từ: ''was happened'', ''was arrived'', ''was died''.
- Thiếu trợ động từ ''be'' (ví dụ: ''The letter sent yesterday'' thay vì ''was sent'').
- Quên giới từ đi kèm cụm động từ khi chuyển bị động (''is looked after'', ''was put off'').', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (204, 1, 'Công thức cốt lõi & 3 mẹo chọn nhanh', 'Bị động luôn có dạng: BE (chia theo thì & chủ ngữ) + V3/V-ed.
Tiếp diễn bị động bắt buộc có ''being'' (is being repaired). Hoàn thành bị động có ''been'' (has been sent). Sau Modal dùng ''be + V3'' (must be done).', 'The new software is being tested by the engineers right now.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (204, 2, 'Các dạng bị động đặc biệt mức B2', '1) Causative: have/get + vật + V3 (I had my laptop repaired).
2) Động từ tường thuật: It is said that... / He is said to be / to have left.
3) Cụm động từ giữ nguyên giới từ: The meeting was put off.
4) make/see/hear + V -> bị động thêm ''to'': He was made to pay.', 'She was made to wait for an hour, and her bag is reported to have been found.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (205, 'GRAMMAR_VOCAB', 2, 'education', 'Phương pháp học 12 chủ đề Từ vựng & 7 dạng bài Vocabulary Aptis', 'B1', 'PUBLISHED', 'Cách học 12 topic từ vựng trong 6 ngày theo collocation và chiến lược xử lý 7 dạng câu hỏi phần Vocabulary (25 câu).', '1. Học 2 topic/ngày theo cụm collocation (meet a deadline, apply for a job, reduce emissions), không học từ đơn lẻ.
2. Nắm 5 nhóm câu hỏi: Định nghĩa-Từ, Điền từ vào câu, Đồng nghĩa, Collocation, Dạng từ/Cụm động từ.
3. Kiểm tra từ loại (danh/động/tính/trạng) cần điền trước khi chọn nghĩa.', '- Chỉ học nghĩa tiếng Việt rời rạc mà bỏ qua cụm từ đi kèm (ví dụ nhầm ''make a favour'' thay vì ''do a favour'').
- Bỏ qua sắc thái trang trọng/thân mật khi ghép từ đồng nghĩa.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (205, 1, '12 chủ đề từ vựng trọng tâm của Aptis General', '1. Education | 2. Work | 3. Health | 4. Travel | 5. Food | 6. Shopping & Money | 7. Environment & Weather | 8. Technology & Media | 9. Family, Feelings & Character | 10. Housing & City Life | 11. Hobbies, Sport & Entertainment | 12. Society & Community.', 'Instead of learning ''deadline'' alone, learn ''meet a deadline'' and ''hand in an assignment''.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (205, 2, 'Chiến lược 7 dạng bài tập Từ vựng', '1) Đồng nghĩa (enormous = huge, purchase = buy)
2) Nối định nghĩa với từ (lecturer, receipt, itinerary)
3) Điền từ ngữ cảnh
4) Collocation (fasten a seat belt, make a profit)
5) Word form
6) Phrasal verbs (put off, run out of, get over)
7) Nghĩa theo ngữ cảnh trong Reading.', 'The flight was put off due to the storm, so passengers asked for a refund.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (206, 'READING', 1, 'education', 'Reading Part 1 & Part 2: Chiến lược chọn từ ngữ cảnh và sắp xếp câu liên kết', 'B1', 'PUBLISHED', 'Phân bổ thời gian chuẩn (5 phút P1, 8 phút P2) và phương pháp nhận diện mạch liên kết khi sắp xếp 5 câu sau câu mở đầu.', '1. Part 1: Đọc trọn câu để bắt ngữ pháp + collocation (apologise for, run out of, fasten).
2. Part 2: Đọc kỹ câu 1 cố định -> tìm câu 2 dựa trên đại từ (he, she, it, this, they), mạo từ (a -> the), từ nối trình tự (First, Then, However, As a result, Finally).
3. Đọc lại cả đoạn sau khi xếp để kiểm tra logic.', '- Xếp câu chứa đại từ thay thế (''This problem'', ''He'', ''There'') lên trước khi đối tượng được giới thiệu.
- Bỏ qua các mốc thời gian rõ ràng trong tiểu sử/câu chuyện.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (206, 1, 'Part 1: Chọn từ trong văn bản ngắn (5 phút)', 'Tập trung vào cụm cố định (do a favour, look forward to), giới từ, thì động từ và phân biệt từ dễ nhầm (boring/bored, bring/borrow).', 'We have run out of milk, so could you pick some up on your way home?');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (206, 2, 'Part 2: 4 manh mối vàng để sắp xếp câu (8 phút)', 'Manh mối 1: Trình tự thời gian (First -> Then -> After that -> Finally).
Manh mối 2: Đại từ & mạo từ (a new laptop -> it / the device).
Manh mối 3: Chuyển hướng đối lập (However, But) luôn đứng sau ý tích cực/nền.
Manh mối 4: Nguyên nhân -> Kết quả (As a result, Therefore).', 'Venice is built on islands. Millions visit every year. However, huge crowds cause problems. As a result, the city plans to limit visitors.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (207, 'READING', 3, 'community', 'Reading Part 3 & Part 4: Bắt từ chỉ ý kiến, Paraphrase và Ghép tiêu đề 7/8', 'B2', 'PUBLISHED', 'Kỹ thuật gạch chân động từ thái độ trong Part 3 (4 người – 7 ý kiến) và đọc câu chủ đề + loại trừ 1 tiêu đề thừa trong Part 4.', '1. Part 3 (8 phút): Đọc từng người A–D, tóm tắt thái độ (ủng hộ / phản đối / lý do). Lưu ý 1 người có thể khớp nhiều ý kiến.
2. Part 4 (12 phút): Đọc cả 8 tiêu đề trước, gạch từ khóa -> đọc câu đầu & câu cuối mỗi đoạn -> chọn theo Ý CHÍNH, không chọn theo từ lặp lại.
3. Học bảng Paraphrase (increase=rise, vital=essential, affordable=inexpensive).', '- Bị bẫy trùng từ ở Part 4 (tiêu đề lặp đúng 1 từ phụ trong đoạn nhưng sai ý chính toàn đoạn).
- Hiểu nhầm câu phủ định kép ở Part 3 (''I do not mind walking'' = chấp nhận được, không phải ghét).', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (207, 1, 'Bảng từ chỉ thái độ cho Reading Part 3', 'Thích: keen on, fond of, enjoy | Ghét: cannot stand, dislike | Ủng hộ: in favour of, support | Phản đối: object to, oppose | Không phiền: do not mind | Lo ngại: concerned about, worried about | Vô ích: a waste of time.', 'I do not mind a smaller flat as long as the commute is short.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (207, 2, 'Chiến lược Ghép tiêu đề Part 4 (7 đoạn – 8 tiêu đề)', 'Không đọc từng chữ cả bài 750 từ. Đọc 8 tiêu đề trước để nắm khung chủ đề, sau đó đọc 2 câu đầu + câu cuối từng đoạn, nối các đoạn rõ nhất trước rồi loại trừ 1 tiêu đề nhiễu.', 'Paragraph about electric light changing sleep since 100 years ago -> ''Sleep through history''.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (208, 'LISTENING', 1, 'travel', 'Listening Part 1 & Part 2: Bắt số liệu, bẫy đổi ý & ghép 4 người nói', 'B1', 'PUBLISHED', 'Chiến thuật tận dụng 2 lượt nghe để xử lý 5 nhóm thông tin Part 1 (số, giờ, giá, địa điểm, thông báo) và 6 lựa chọn Part 2 (thừa 2).', '1. Đọc câu hỏi trước khi bấm phát, xác định loại dữ liệu cần bắt (số điện thoại, giờ, giá, phòng).
2. Ghi nhanh số/tên ra giấy; cảnh giác cặp dễ nhầm: thirteen/thirty, fifteen/fifty, fourteen/forty.
3. Chú ý bẫy đổi ý (''Actually...'', ''No, wait...'', ''not at the university'').
4. Lượt 1 bắt ý chính & chọn, Lượt 2 kiểm tra kỹ các câu phân vân.', '- Chọn ngay con số đầu tiên nghe được mà bỏ qua câu sửa hoặc phép cộng/trừ (''80 pounds + extra 10 for breakfast = 90'').
- Bỏ lỡ từ đồng nghĩa trong Part 2 (người nói dùng ''vintage shops'' cho đáp án ''buy second-hand'').', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (208, 1, '5 nhóm bẫy kinh điển của Listening Part 1', '1) Mã/số điện thoại/postcode (oh = 0, double seven = 77).
2) Giờ & ngày (quarter past, half past, five to four, cộng thời lượng phim).
3) Giá tiền (vé 1 chiều vs khứ hồi, giảm giá, tính tổng giỏ hàng).
4) Chỉ đường (opposite vs next to vs between).
5) Thông báo hoãn/đổi cổng (gate 9 thay vì gate 4).', 'The room is £80 a night, and breakfast costs an extra £10 -> Total with breakfast: £90.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (208, 2, 'Cách làm Listening Part 2 (4 người nói – 6 lựa chọn)', 'Đọc 6 lựa chọn trước và đoán từ đồng nghĩa có thể xuất hiện. Mỗi người nói chỉ khớp 1 lựa chọn chính; có 2 lựa chọn thừa để gây nhiễu.', 'Speaker: ''I watched tutorials until I could play guitar without lessons'' -> ''I learned it online''.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (209, 'LISTENING', 3, 'work', 'Listening Part 3 & Part 4: Xác định Man/Woman/Both & Thái độ bài nói dài', 'B2', 'PUBLISHED', 'Kỹ thuật đánh dấu nhanh ai đồng tình/phản đối trong hội thoại Part 3 và bắt giọng điệu/mục đích trong bài nói dài Part 4.', '1. Part 3: Kẻ bảng nhỏ M / W / B. Chú ý tín hiệu đồng tình (''I agree'', ''True'', ''Good idea'', ''That sounds fair'') -> Both; tín hiệu phản đối (''I''m not sure'', ''I''d rather...'', ''though'').
2. Part 4: Nghe mục đích người nói ở 2 câu đầu và kết luận ở 2 câu cuối. Chú ý trạng từ thái độ (honestly, unfortunately, delighted, I''m sorry for the short notice).', '- Thấy một người nhắc đến chủ đề là chọn ngay mà không nghe xem người kia có đồng ý hay không.
- Chọn đáp án chứa từ lặp nguyên văn nhưng trái ý chính trong Part 4.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (209, 1, 'Tín hiệu nhận diện Man / Woman / Both (Part 3)', 'Nếu người A nêu ý và người B nói ''I agree / That''s true / Good point / Both of us'' -> chọn BOTH. Nếu người B chuyển hướng bằng ''but / however / I''d prefer...'' -> chỉ chọn người nêu ý ban đầu.', 'Man: ''Recipe books are expensive.'' Woman: ''I agree, the good ones are.'' -> Both.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (209, 2, 'Bắt thái độ và mục đích trong Part 4', 'Câu hỏi Part 4 thường hỏi: Why is the speaker calling? / What is the main complaint? / What does the speaker recommend? Hãy nghe kỹ động từ chỉ hành động và thái độ tổng thể.', 'Manager: ''I''m sorry for the short notice, tomorrow''s meeting starts an hour earlier'' -> Apologise for a schedule change.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (210, 'WRITING', 1, 'hobbies', 'Writing Part 1, 2 & 3: Tin nhắn ngắn, đoạn 20–30 từ & Diễn đàn 30–40 từ/câu', 'B1', 'PUBLISHED', 'Phân bổ thời gian chuẩn (P1: 3 phút, P2: 7 phút, P3: 10 phút) để dành trọn 30 phút cho Part 4 mà vẫn đạt điểm chắc ở 3 phần đầu.', '1. Part 1 (3 phút): Trả lời 1–3 từ đúng loại thông tin (tên, số, món ăn), không viết cả câu dài.
2. Part 2 (7 phút, 20–30 từ): Viết 2–3 câu hoàn chỉnh có chủ ngữ + động từ, trả lời đúng yêu cầu, không viết quá dài.
3. Part 3 (10 phút, 30–40 từ/câu): Giọng thân mật, mỗi câu trả lời theo khung Ý kiến -> Lý do -> Ví dụ ngắn.', '- Dành quá nhiều thời gian (15–20 phút) cho Part 1–3 khiến Part 4 không kịp viết email trang trọng.
- Viết thiếu chủ ngữ hoặc sai dấu câu ở Part 2 & Part 3.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (210, 1, 'Part 1 (1–3 từ) & Part 2 (20–30 từ)', 'Part 1: trả lời trực diện (ví dụ: ''Favourite sport?'' -> ''badminton'').
Part 2: 2–3 câu rõ ràng, kiểm tra số từ nằm gọn trong khoảng 20–30 từ.', 'I run three times a week, usually five kilometres in the evening. I want to join a club because running with others is more motivating. (27 words)');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (210, 2, 'Part 3: 3 câu hỏi diễn đàn (30–40 từ mỗi câu)', 'Viết giọng tự nhiên như nhắn trên diễn đàn câu lạc bộ. Mỗi câu trả lời nên gồm 2–3 câu ngắn: trả lời thẳng + giải thích ''because/since'' + ví dụ cá nhân.', 'I use my laptop every day to write reports and join online meetings. I also use apps to organise my tasks, which saves time and helps me meet deadlines. (30 words)');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (211, 'WRITING', 4, 'community', 'Writing Part 4: Cặp Email Thân mật & Trang trọng + 15 lỗi người Việt hay mắc', 'B2', 'PUBLISHED', 'Làm chủ hoàn toàn cặp email Part 4 (40–50 từ thân mật & 120–150 từ trang trọng) và bảng rà soát 15 lỗi ngữ pháp/dùng từ kinh điển.', '1. Email thân mật (5 phút, 40–50 từ): 3 ý (tin gì -> cảm xúc -> rủ/hỏi bạn), dùng viết tắt (I''m, can''t), kết ''Best / See you''.
2. Email trang trọng (20 phút, 120–150 từ): 4 đoạn (Mở nêu mục đích -> 2 lý do phản hồi/phản đối -> Đề xuất cụ thể -> Kết lịch sự). KHÔNG viết tắt.
3. Quy tắc vàng lời kết: ''Dear Sir or Madam'' -> ''Yours faithfully''; ''Dear Mr/Ms [Name]'' -> ''Yours sincerely''.', '- Viết ''I very like'', ''People is'', ''more better'', ''discuss about'', ''depends of'', ''I am agree'', ''According to me'', ''many informations''.
- Quên trả lời 1 trong 2 yêu cầu đề (ví dụ chỉ phàn nàn mà quên đề xuất giải pháp).', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (211, 1, 'Khung 4 đoạn cho Email Trang trọng (120–150 từ)', 'Đoạn 1: Dear Sir or Madam / Dear Mr Harris, I am writing to express my concern/disappointment about...
Đoạn 2: Firstly, ... Secondly, ...
Đoạn 3: I would therefore like to suggest...
Đoạn 4: I would be grateful if you could reconsider... I look forward to hearing from you. Yours faithfully/sincerely, [Full Name].', 'Dear Sir or Madam, I am writing to express my strong opposition to the plan to charge an entrance fee for Central Park.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (211, 2, 'Bảng sửa nhanh lỗi kinh điển của người học Việt Nam', 'Sai -> Đúng:
• I very like -> I really like
• People is -> People are
• more better -> much better
• discuss about -> discuss
• depends of -> depends on
• I am agree -> I agree
• According to me -> In my opinion
• many informations -> a lot of information.', 'In my opinion, the new schedule is much better and I agree with your suggestion.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (212, 'SPEAKING', 1, 'hobbies', 'Speaking Part 1 & Part 2: Công thức 30s cá nhân & Khung 5 bước mô tả tranh (45s)', 'B1', 'PUBLISHED', 'Xây dựng phản xạ nói liên tục không ngập ngừng cho Part 1 (30s/câu) và Part 2 (mô tả 1 tranh + 2 câu liên hệ trong 45s/câu).', '1. Tốc độ mục tiêu: 130–150 từ/phút (~70 từ cho 30s, ~100 từ cho 45s).
2. Part 1: Trả lời thẳng -> Lý do -> Ví dụ cụ thể -> Kết ngắn (dùng ít nhất 2 từ nối).
3. Part 2 mô tả tranh theo 5 bước: Where -> Who -> What are they doing -> Details (foreground/background) -> Feeling/Guess.', '- Trả lời 1 câu ngắn rồi im lặng suốt 20 giây còn lại.
- Quên chia thì Hiện tại tiếp diễn khi mô tả hành động đang diễn ra trong tranh.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (212, 1, 'Part 1 (30 giây/câu — 3 câu cá nhân)', 'Áp dụng cấu trúc 4 ý: Direct answer + Reason (because/since) + Specific example (For example / Last week) + Short wrap-up. Luôn nói hết thời gian hoặc gần hết 30 giây.', 'I prefer paper books because I like the feel of the pages without my eyes getting tired. However, e-books are practical when I travel because I can carry many books on my phone.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (212, 2, 'Part 2 (45 giây/câu — 1 tranh & 2 câu liên hệ)', 'Câu 1 (Tả tranh): In this picture I can see... In the foreground... In the background... They seem to be... It looks like they are feeling...
Câu 2 (Trải nghiệm cá nhân): kể thật hoặc hợp lý (when, where, who, feeling).
Câu 3 (Ý kiến): nêu quan điểm + 2 lý do + ví dụ.', 'In this picture I can see a doctor and a patient in a clinic. The doctor is checking the patient''s blood pressure and smiling, so the news seems good.');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (213, 'SPEAKING', 3, 'work', 'Speaking Part 3 & Part 4: So sánh 2 tranh & Chiến lược 1 phút nháp – 2 phút nói', 'B2', 'PUBLISHED', 'Cách so sánh 2 bức tranh mạch lạc ở Part 3 (45s/câu) và phân bổ 40 giây/câu cho 3 câu hỏi trừu tượng ở Part 4 (1 phút chuẩn bị, 2 phút nói).', '1. Part 3: Điểm giống (Both pictures show...) -> Khác biệt 1 (In the first... whereas in the second...) -> Khác biệt 2 -> Nhận xét cá nhân.
2. Part 4: Trong 1 phút nháp, CHỈ ghi 3 từ khóa cho mỗi câu (Ý – Lý do – Ví dụ), KHÔNG viết cả câu dài. Nói đều ~40 giây mỗi câu để hoàn thành trọn vẹn cả 3 câu.
3. Bí từ dùng cụm cứu nguy: ''What I mean is...'', ''Let me put it another way''.', '- Dành cả phút đầu Part 4 để mô tả tranh (tranh Part 4 chỉ là gợi ý chủ đề, KHÔNG cần tả tranh).
- Nói quá dài ở câu 1 Part 4 rồi bị hết giờ bỏ sót câu 3.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (213, 1, 'Part 3: So sánh 2 bức tranh (45 giây/câu)', 'Luôn mở bằng điểm chung, sau đó dùng từ nối tương phản (whereas, while, on the other hand) để so sánh 2 khía cạnh (môi trường, cảm xúc, lợi ích) và chốt bằng suy đoán (might, probably).', 'Both pictures show people working. In the first, a woman is focusing alone at home, whereas in the second, a team is discussing ideas around a table.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (213, 2, 'Part 4: 1 phút nháp – 2 phút nói trọn 3 câu', 'Chia mốc thời gian: 0:00–0:40 trả lời câu 1 (trải nghiệm), 0:40–1:20 trả lời câu 2 (cảm nhận/lý do), 1:20–2:00 trả lời câu 3 (góc nhìn xã hội). Dùng công thức ORER: Opinion -> Reason -> Example -> Result.', 'Firstly, I''d like to talk about a memorable trip to Hoi An... Moving on to the second question, travel broadens the mind because... Finally, regarding tourism''s impact...');
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (214, 'GRAMMAR_VOCAB', 1, 'education', 'Cẩm nang chiến lược Aptis General & Lộ trình ôn 25 ngày (B1–B2)', 'B1', 'PUBLISHED', 'Tổng quan cấu trúc đề thi 5 thành phần, phân bổ thời gian phòng thi và lộ trình 4 giai đoạn trong 25 ngày dành cho mục tiêu B1–B2.', '1. Phân bổ thời gian ôn tập đề xuất: Speaking 30%, Writing 30%, Grammar & Vocab 15%, Listening 13%, Reading 12%.
2. Không bỏ trống bất kỳ câu nào vì trắc nghiệm không trừ điểm sai.
3. Vòng lặp mỗi ngày: Học lý thuyết -> Làm bài bấm giờ -> Tự chấm/Nhận phản hồi AI -> Ghi lỗi sai -> Làm lại sau 2 ngày.', '- Học dàn trải mà không bấm giờ làm bài.
- Không ghi lại lỗi sai lặp lại sau mỗi lần luyện đề.', 'Synthesized from user Drive study materials');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (214, 1, 'Cấu trúc thời gian phòng thi tham khảo', 'Speaking (~12 phút, thi đầu tiên) -> Listening (~40 phút, tối đa 2 lượt nghe) -> Grammar & Vocabulary (25 phút, 50 câu) -> Reading (35 phút, 4 phần) -> Writing (50 phút, 4 phần). (Xác nhận lại quy định mới nhất từ đơn vị tổ chức thi trước ngày thi.)', 'Warm up by speaking English aloud for 10 minutes before entering the test room.');
INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (214, 2, 'Lộ trình 4 giai đoạn trong 25 ngày', '• Giai đoạn 1 (Ngày 1–7): Chẩn đoán, nắm khung Speaking P1–P3, Writing P1–P3, nền tảng Thì & Giới từ.
• Giai đoạn 2 (Ngày 8–14): Chuyên sâu Speaking P4, Writing P4 (Email thân mật/trang trọng), Reading P2–P4, 12 topic từ vựng.
• Giai đoạn 3 (Ngày 15–22): Tăng tốc bấm giờ, làm đề tổng hợp và sửa 2 điểm yếu nhất.
• Giai đoạn 4 (Ngày 23–25): Ôn bảng lỗi sai, khung câu, giữ sức khỏe và ngủ sớm.', 'Consistency beats cramming: 2.5 hours daily with timed practice builds steady B1-B2 confidence.');

-- 3. 6 Additional Study Templates
INSERT INTO templates (id, skill, part_number, purpose, estimated_level, title, status) VALUES (201, 'SPEAKING', 3, 'So sánh 2 bức tranh & trả lời 2 câu mở rộng (45s/câu)', 'B1', 'Khung Speaking Part 3: Điểm giống → Khác biệt 1 & 2 → Đánh giá cá nhân', 'PUBLISHED');
INSERT INTO template_versions (template_id, version_number, structure_vi, fill_in_frames_en, sample_en, mistakes_to_avoid_vi, personalization_tip_vi) VALUES (201, 1, '1. Nêu điểm chung của 2 ảnh
2. So sánh điểm khác biệt chính (môi trường/hoạt động)
3. So sánh không khí/cảm giác
4. Chốt suy đoán cá nhân', 'Both pictures show [common theme], but in different situations.
In the first picture, [subject 1] is [action 1], whereas in the second picture, [subject 2] is [action 2].
The main difference is that the first one looks [adj 1], while the second seems [adj 2].
I would guess that [personal comment/speculation].', 'Both pictures show people studying, but in different environments. In the first one, a student is alone at home with a laptop, whereas in the second one a teacher is standing in front of a full classroom. The main difference is that online learning looks flexible and quiet, while the classroom looks more social and structured.', 'Không mô tả rời rạc từng ảnh như Part 2; bắt buộc có từ nối so sánh (both, whereas, while, compared to).', 'Với Q2 và Q3 (ai thích hơn / cái nào hiệu quả hơn), dùng khung ''People who... might prefer... because...'' kèm 1 ví dụ thật.');
INSERT INTO templates (id, skill, part_number, purpose, estimated_level, title, status) VALUES (202, 'SPEAKING', 4, 'Trả lời 3 câu hỏi trừu tượng trong 2 phút (1 phút nháp)', 'B2', 'Khung Speaking Part 4: Phân bổ 40 giây/câu theo công thức ORER', 'PUBLISHED');
INSERT INTO template_versions (template_id, version_number, structure_vi, fill_in_frames_en, sample_en, mistakes_to_avoid_vi, personalization_tip_vi) VALUES (202, 1, '1. Câu 1 (0:00–0:40): Kể trải nghiệm thật ngắn gọn (When, Where, What happened)
2. Câu 2 (0:40–1:20): Cảm nhận hoặc lý do (Opinion + Reason)
3. Câu 3 (1:20–2:00): Góc nhìn chung/xã hội (2 mặt + kết luận)', 'Firstly, I''d like to talk about a time when [experience]. It happened [when/where], and [short detail].
Moving on to the second question, I felt [feeling] because [reason]. For example, [example].
Finally, regarding [general topic], I believe that [opinion]. On the one hand, [point 1]; on the other hand, [point 2]. Overall, [conclusion].', 'Firstly, I''d like to talk about a memorable trip to Hoi An last summer with my university friends. Moving on to the second question, travel really broadens the mind because meeting people from different regions makes you more open-minded and independent. Finally, regarding tourism''s impact on local communities, on the one hand it creates jobs and income, but on the other hand overcrowding can raise prices, so local heritage must be protected.', 'Tuyệt đối không dành thời gian tả bức ảnh ở Part 4; không viết cả câu dài trong 1 phút nháp (chỉ ghi 3 từ khóa/câu).', 'Luôn dùng từ chuyển ý (Firstly / Moving on to / Finally) để giám khảo nhận ra bạn đã trả lời trọn vẹn cả 3 câu.');
INSERT INTO templates (id, skill, part_number, purpose, estimated_level, title, status) VALUES (203, 'SPEAKING', 1, 'Xử lý khi bí từ, câu giờ tự nhiên và tự sửa lỗi', 'B1', 'Cụm từ ''cứu nguy'' giữ độ trôi chảy (Fluency) cho mọi phần Speaking', 'PUBLISHED');
INSERT INTO template_versions (template_id, version_number, structure_vi, fill_in_frames_en, sample_en, mistakes_to_avoid_vi, personalization_tip_vi) VALUES (203, 1, '1. Diễn đạt lại khi quên từ
2. Mua 2 giây suy nghĩ tự nhiên
3. Tự sửa nhanh một lần rồi nói tiếp', '- Khi quên từ: ''What I mean is...'' / ''It is a kind of [category] that you use for [purpose].'' / ''Let me put it another way...''
- Khi cần 2 giây nghĩ ý: ''That''s an interesting question; I''d say...'' / ''Well, off the top of my head...''
- Khi nói nhầm: ''Sorry, I meant [correct word]...''', 'I like going to a place — well, it''s a kind of quiet garden café where students can read and drink tea. What I mean is, I prefer peaceful spots to noisy shopping centres.', 'Không im lặng quá 3 giây và không lặp lại lỗi sai nhiều lần gây rối mạch nói.', 'Luyện đọc thành tiếng 3 cụm cứu nguy này trước ngày thi để dùng tự nhiên như phản xạ.');
INSERT INTO templates (id, skill, part_number, purpose, estimated_level, title, status) VALUES (204, 'WRITING', 2, 'Viết đoạn ngắn 20–30 từ đăng ký câu lạc bộ', 'B1', 'Khung Writing Part 2: 2–3 câu đủ ý trong 20–30 từ', 'PUBLISHED');
INSERT INTO template_versions (template_id, version_number, structure_vi, fill_in_frames_en, sample_en, mistakes_to_avoid_vi, personalization_tip_vi) VALUES (204, 1, '1. Câu 1: Nêu kinh nghiệm hoặc thói quen hiện tại
2. Câu 2: Nêu lý do tham gia / điều bạn có thể đóng góp', 'I have [experience/habit] for [duration/frequency]. I would like to join [club/class] because I want to [goal 1] and [goal 2].', 'I run three times a week, usually five kilometres in the evening. I want to join your club because running with others is more fun and motivating.', 'Không viết câu cụt thiếu chủ ngữ; tránh viết quá 35–40 từ làm mất thời gian của Part 4.', 'Kiểm tra bộ đếm từ ngay phía trên khung soạn thảo để giữ gọn trong 20–30 từ.');
INSERT INTO templates (id, skill, part_number, purpose, estimated_level, title, status) VALUES (205, 'WRITING', 3, 'Trả lời 3 câu hỏi trên diễn đàn câu lạc bộ (30–40 từ/câu)', 'B1', 'Khung Writing Part 3: Ý kiến → Lý do → Ví dụ ngắn (giọng thân mật)', 'PUBLISHED');
INSERT INTO template_versions (template_id, version_number, structure_vi, fill_in_frames_en, sample_en, mistakes_to_avoid_vi, personalization_tip_vi) VALUES (205, 1, '1. Trả lời trực tiếp câu hỏi
2. Thêm 1 lý do với because/since
3. Mở rộng bằng ví dụ hoặc quan điểm cân bằng (However/Also)', 'Personally, I think [direct answer] because [reason]. For example, [personal example]. However, [balanced detail or extra benefit].', 'I think eating at home is better because it is cheaper and healthier, and you can control the ingredients. However, restaurants are fun for special occasions, so I enjoy going out once or twice a month.', 'Tránh trả lời quá ngắn dưới 20 từ hoặc viết kiểu quá trang trọng cứng nhắc trong khung chat diễn đàn.', 'Đọc kỹ từng câu hỏi trong 3 câu để không bỏ sót vế phụ (như ''and why?'').');
INSERT INTO templates (id, skill, part_number, purpose, estimated_level, title, status) VALUES (206, 'WRITING', 4, 'Đối chiếu cụm từ chức năng: Email Thân mật vs Trang trọng', 'B2', 'Bảng đối chiếu Register cho Writing Part 4 (40–50w vs 120–150w)', 'PUBLISHED');
INSERT INTO template_versions (template_id, version_number, structure_vi, fill_in_frames_en, sample_en, mistakes_to_avoid_vi, personalization_tip_vi) VALUES (206, 1, '1. Mở đầu & nêu lý do viết
2. Bày tỏ cảm xúc & nêu 2 lý do
3. Đề xuất giải pháp & yêu cầu
4. Kết thư đúng quy tắc xưng hô', '[Thân mật]: Hi [Name], Did you hear about...? I''m really upset because... Why don''t we...? Write back soon! [Name]
[Trang trọng]: Dear Sir or Madam / Dear Mr [Name], I am writing to express my concern about... Firstly, ... Secondly, ... I would therefore like to suggest that... I would be grateful if you could... I look forward to hearing from you. Yours faithfully / Yours sincerely, [Full Name]', 'Informal: Hi Lan, Guess what? The city is going to charge an entrance fee for Central Park next month! We jog there every weekend. Shall we sign the petition together? Let me know! Hoa

Formal: Dear Sir or Madam, I am writing to express my strong opposition to the plan to charge an entrance fee for Central Park. Firstly, a fee would make the park unaffordable for students and families. Secondly, fewer people would exercise outdoors. I would therefore suggest keeping the park free and raising funds through special events. I look forward to your reply. Yours faithfully, Hoa Pham', 'Không dùng từ viết tắt (don''t, I''m, can''t) trong email trang trọng. Nhớ: Dear Sir or Madam -> Yours faithfully; Dear Mr/Ms Name -> Yours sincerely.', 'Luôn dành ít nhất 2 phút cuối để soát chính tả, dấu câu và số từ (120–150 từ cho email trang trọng).');

-- 4. 60 Curated Vocabulary Entries (5 per topic across all 12 topics)
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (201, 'curriculum', 'noun', '/kəˈrɪk.jə.ləm/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (201, 1, 'chương trình học', 'Giáo dục phổ thông/đại học', 'The school curriculum now includes coding and environmental studies.', 'school curriculum, national curriculum');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (201, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (201, 'SYNONYM', 'syllabus', 'Syllabus thường chỉ đề cương một môn cụ thể.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (202, 'assignment', 'noun', '/əˈsaɪn.mənt/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (202, 1, 'bài tập lớn, bài được giao', 'Học tập, đại học', 'I have to hand in my history assignment before Friday.', 'hand in an assignment, complete an assignment');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (202, 1);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (203, 'scholarship', 'noun', '/ˈskɒl.ə.ʃɪp/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (203, 1, 'học bổng', 'Hỗ trợ tài chính học tập', 'She won a scholarship to study engineering abroad.', 'win a scholarship, apply for a scholarship');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (203, 1);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (204, 'compulsory', 'adjective', '/kəmˈpʌl.sər.i/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (204, 1, 'bắt buộc', 'Môn học, quy định', 'English is a compulsory subject in many Vietnamese schools.', 'compulsory subject, compulsory attendance');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (204, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (204, 'ANTONYM', 'optional', 'Optional = tự chọn, không bắt buộc.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (205, 'enrol', 'verb', '/ɪnˈrəʊl/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (205, 1, 'đăng ký theo học', 'Khóa học, trường lớp', 'Over thirty students enrolled on the evening speaking course.', 'enrol on a course, enrol in a class');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (205, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (205, 'SYNONYM', 'register', 'Register dùng rộng hơn cho nhiều dịch vụ.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (206, 'colleague', 'noun', '/ˈkɒl.iːɡ/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (206, 1, 'đồng nghiệp', 'Môi trường công sở', 'I get on well with most of my colleagues in the office.', 'get on with colleagues, work colleague');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (206, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (206, 'SYNONYM', 'co-worker', 'Co-worker phổ biến hơn ở tiếng Anh Mỹ.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (207, 'promotion', 'noun', '/prəˈməʊ.ʃən/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (207, 1, 'sự thăng chức', 'Sự nghiệp, công việc', 'He received a promotion after leading the project successfully.', 'get a promotion, earn a promotion');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (207, 2);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (208, 'resign', 'verb', '/rɪˈzaɪn/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (208, 1, 'từ chức, xin nghỉ việc', 'Công việc trang trọng', 'She decided to resign from her job to start her own business.', 'resign from a job, resign as manager');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (208, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (208, 'SYNONYM', 'quit', '''Quit'' mang sắc thái thân mật hơn ''resign''.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (209, 'vacancy', 'noun', '/ˈveɪ.kən.si/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (209, 1, 'vị trí đang tuyển dụng; phòng trống', 'Tuyển dụng / khách sạn', 'The company advertised a job vacancy for an office assistant.', 'job vacancy, fill a vacancy');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (209, 2);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (210, 'overtime', 'noun', '/ˈəʊ.və.taɪm/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (210, 1, 'giờ làm thêm', 'Công việc', 'Many employees had to work overtime before the product launch.', 'work overtime, overtime pay');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (210, 2);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (211, 'tournament', 'noun', '/ˈtʊə.nə.mənt/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (211, 1, 'giải đấu', 'Thể thao', 'Our university team won the regional badminton tournament.', 'enter a tournament, win a tournament');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (211, 3);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (212, 'audience', 'noun', '/ˈɔː.di.əns/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (212, 1, 'khán giả', 'Biểu diễn, hòa nhạc, rạp hát', 'The audience clapped loudly at the end of the performance.', 'large audience, target audience');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (212, 3);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (213, 'exhibition', 'noun', '/ˌek.sɪˈbɪʃ.ən/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (213, 1, 'cuộc triển lãm', 'Nghệ thuật, bảo tàng', 'We visited a photography exhibition at the city museum.', 'art exhibition, hold an exhibition');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (213, 3);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (214, 'rehearse', 'verb', '/rɪˈhɜːs/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (214, 1, 'diễn tập, tập dượt', 'Âm nhạc, kịch', 'The choir rehearses twice a week before the winter concert.', 'rehearse a play, rehearse for a concert');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (214, 3);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (215, 'amateur', 'adjective', '/ˈæm.ə.tər/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (215, 1, 'nghiệp dư', 'Thể thao, nghệ thuật', 'He is an amateur photographer who loves taking nature shots.', 'amateur club, amateur player');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (215, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (215, 'ANTONYM', 'professional', 'Trái nghĩa trực tiếp trong thể thao/nghệ thuật.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (216, 'destination', 'noun', '/ˌdes.tɪˈneɪ.ʃən/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (216, 1, 'điểm đến', 'Du lịch', 'Hoi An is a popular holiday destination for both local and foreign visitors.', 'holiday destination, final destination');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (216, 4);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (217, 'itinerary', 'noun', '/aɪˈtɪn.ər.ər.i/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (217, 1, 'lịch trình chuyến đi', 'Lên kế hoạch du lịch', 'We prepared a detailed itinerary for our five-day trip.', 'travel itinerary, tight itinerary');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (217, 4);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (218, 'accommodation', 'noun', '/əˌkɒm.əˈdeɪ.ʃən/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (218, 1, 'chỗ ở (không đếm được)', 'Du lịch, sinh viên', 'Finding affordable accommodation near the city centre can be hard.', 'find accommodation, student accommodation');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (218, 4);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (218, 12);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (219, 'fare', 'noun', '/feər/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (219, 1, 'giá vé phương tiện đi lại', 'Xe buýt, tàu, máy bay', 'The bus fare increased slightly at the beginning of the year.', 'bus fare, train fare, return fare');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (219, 4);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (219, 8);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (220, 'rush hour', 'noun', '/ˈrʌʃ aʊər/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (220, 1, 'giờ cao điểm', 'Giao thông đô thị', 'Cycling is often faster than taking the bus during rush hour.', 'during rush hour, avoid rush hour');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (220, 4);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (220, 12);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (221, 'device', 'noun', '/dɪˈvaɪs/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (221, 1, 'thiết bị', 'Điện tử, công nghệ', 'Switching off electronic devices an hour before bed improves sleep.', 'electronic device, mobile device');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (221, 5);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (222, 'software', 'noun', '/ˈsɒft.weər/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (222, 1, 'phần mềm (không đếm được)', 'Máy tính', 'Remember to update your software regularly for better security.', 'install software, free software');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (222, 5);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (223, 'innovation', 'noun', '/ˌɪn.əˈveɪ.ʃən/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (223, 1, 'sự đổi mới, sáng tạo', 'Công nghệ, kinh doanh', 'Technological innovation has changed the way students learn languages.', 'technological innovation, encourage innovation');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (223, 5);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (223, 2);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (224, 'journalist', 'noun', '/ˈdʒɜː.nə.lɪst/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (224, 1, 'nhà báo', 'Truyền thông', 'The journalist interviewed local residents about the new playground.', 'investigative journalist, local journalist');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (224, 5);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (225, 'subscribe', 'verb', '/səbˈskraɪb/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (225, 1, 'đăng ký theo dõi / đặt mua định kỳ', 'Kênh online, báo chí', 'I subscribed to a British English podcast to practise listening.', 'subscribe to a channel, subscribe to a magazine');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (225, 5);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (226, 'symptom', 'noun', '/ˈsɪmp.təm/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (226, 1, 'triệu chứng', 'Y tế, bệnh tật', 'A sore throat and mild fever are common symptoms of a cold.', 'common symptom, show symptoms');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (226, 6);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (227, 'recover', 'verb', '/rɪˈkʌv.ər/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (227, 1, 'hồi phục', 'Sức khỏe', 'It took him two weeks to recover completely from the flu.', 'recover from an illness, make a full recovery');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (227, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (227, 'SYNONYM', 'get over', '''Get over'' thân mật hơn, thường dùng trong giao tiếp.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (228, 'balanced diet', 'noun', '/ˌbæl.ənst ˈdaɪ.ət/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (228, 1, 'chế độ ăn cân bằng', 'Dinh dưỡng', 'A balanced diet and regular exercise help prevent many illnesses.', 'eat a balanced diet, maintain a balanced diet');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (228, 6);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (228, 10);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (229, 'exhausted', 'adjective', '/ɪɡˈzɔː.stɪd/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (229, 1, 'kiệt sức, rất mệt', 'Cảm giác thể chất', 'After working ten hours without a break, she felt completely exhausted.', 'feel exhausted, utterly exhausted');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (229, 6);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (229, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (229, 'SYNONYM', 'very tired', 'Exhausted là tính từ mạnh, không đi với ''very''.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (230, 'prescription', 'noun', '/prɪˈskrɪp.ʃən/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (230, 1, 'đơn thuốc', 'Khám bệnh', 'The doctor wrote a prescription for some antibiotics.', 'write a prescription, prescription medicine');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (230, 6);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (231, 'renewable energy', 'noun', '/rɪˈnjuː.ə.bəl ˈen.ə.dʒi/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (231, 1, 'năng lượng tái tạo', 'Môi trường, năng lượng', 'Investing in renewable energy such as solar and wind reduces emissions.', 'renewable energy sources, invest in renewable energy');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (231, 7);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (232, 'endangered', 'adjective', '/ɪnˈdeɪn.dʒəd/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (232, 1, 'có nguy cơ tuyệt chủng', 'Động vật hoang dã', 'Good conservation parks help protect endangered species.', 'endangered species, endangered wildlife');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (232, 7);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (233, 'drought', 'noun', '/draʊt/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (233, 1, 'hạn hán', 'Thời tiết cực đoan', 'A severe drought damaged crops across the southern region.', 'severe drought, suffer from drought');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (233, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (233, 'ANTONYM', 'flood', 'Flood = lũ lụt, hiện tượng đối lập về lượng mưa.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (234, 'conserve', 'verb', '/kənˈsɜːv/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (234, 1, 'bảo tồn, giữ gìn tiết kiệm', 'Tài nguyên, thiên nhiên', 'Citizens are encouraged to conserve water during the dry season.', 'conserve water, conserve energy');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (234, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (234, 'SYNONYM', 'protect', 'Conserve nhấn mạnh sử dụng tiết kiệm, tránh cạn kiệt.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (235, 'forecast', 'noun', '/ˈfɔː.kɑːst/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (235, 1, 'dự báo (thời tiết)', 'Thời tiết, kế hoạch', 'The weather forecast says it will rain on Saturday afternoon.', 'weather forecast, accurate forecast');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (235, 7);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (235, 4);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (236, 'bargain', 'noun', '/ˈbɑː.ɡɪn/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (236, 1, 'món hời (giá rẻ hơn giá trị)', 'Mua sắm', 'I found a real bargain at the winter sale—a coat for half price.', 'a real bargain, hunt for bargains');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (236, 8);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (237, 'refund', 'noun', '/ˈriː.fʌnd/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (237, 1, 'khoản tiền hoàn lại', 'Đổi trả hàng', 'You need to keep the receipt if you want to ask for a refund.', 'ask for a refund, full refund');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (237, 8);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (238, 'receipt', 'noun', '/rɪˈsiːt/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (238, 1, 'hóa đơn biên lai (đã thanh toán)', 'Mua bán', 'Always check your receipt before leaving the supermarket.', 'keep the receipt, ask for a receipt');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (238, 8);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (239, 'afford', 'verb', '/əˈfɔːd/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (239, 1, 'đủ khả năng chi trả', 'Tài chính cá nhân', 'Many students cannot afford high entrance fees every weekend.', 'cannot afford to + V, affordable price');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (239, 8);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (240, 'purchase', 'verb', '/ˈpɜː.tʃəs/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (240, 1, 'mua (trang trọng)', 'Thương mại, bài đọc', 'Customers can purchase tickets online to avoid long queues.', 'purchase online, make a purchase');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (240, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (240, 'SYNONYM', 'buy', '''Purchase'' trang trọng hơn ''buy'', hay gặp trong Reading.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (241, 'volunteer', 'noun', '/ˌvɒl.ənˈtɪər/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (241, 1, 'tình nguyện viên', 'Hoạt động cộng đồng', 'A group of volunteers spent Sunday morning cleaning the local beach.', 'volunteer work, local volunteers');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (241, 9);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (242, 'donate', 'verb', '/dəʊˈneɪt/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (242, 1, 'quyên góp, hiến tặng', 'Từ thiện', 'Many residents donated books and warm clothes to the charity.', 'donate money, donate to charity');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (242, 9);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (243, 'witness', 'noun', '/ˈwɪt.nəs/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (243, 1, 'nhân chứng', 'Pháp luật, sự việc', 'The police spoke to two witnesses who saw the accident.', 'eye witness, witness an event');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (243, 9);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (244, 'penalty', 'noun', '/ˈpen.əl.ti/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (244, 1, 'hình phạt, tiền phạt', 'Luật lệ, thể thao', 'There is a strict penalty for littering in the national park.', 'strict penalty, pay a penalty');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (244, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (244, 'SYNONYM', 'fine', '''Fine'' chỉ riêng tiền phạt.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (245, 'raise awareness', 'phrase', '/reɪz əˈweə.nəs/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (245, 1, 'nâng cao nhận thức', 'Chiến dịch xã hội', 'The student campaign aims to raise awareness of plastic waste.', 'raise awareness of/about');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (245, 9);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (245, 7);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (246, 'ingredient', 'noun', '/ɪnˈɡriː.di.ənt/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (246, 1, 'nguyên liệu nấu ăn', 'Ẩm thực', 'Cooking at home lets you choose fresh and healthy ingredients.', 'fresh ingredients, main ingredient');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (246, 10);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (247, 'nutritious', 'adjective', '/njuːˈtrɪʃ.əs/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (247, 1, 'giàu dinh dưỡng, bổ dưỡng', 'Sức khỏe, ẩm thực', 'A nutritious breakfast gives you energy for morning classes.', 'nutritious meal, nutritious food');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (247, 10);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (247, 6);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (248, 'portion', 'noun', '/ˈpɔː.ʃən/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (248, 1, 'suất ăn, phần ăn', 'Nhà hàng, dinh dưỡng', 'The restaurant serves generous portions at reasonable prices.', 'large portion, generous portion');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (248, 10);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (249, 'beverage', 'noun', '/ˈbev.ər.ɪdʒ/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (249, 1, 'đồ uống (trang trọng)', 'Thực đơn, bài đọc', 'Hot and cold beverages are included in the conference fee.', 'hot beverages, alcoholic/non-alcoholic beverages');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (249, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (249, 'SYNONYM', 'drink', '''Beverage'' trang trọng hơn ''drink''.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (250, 'recipe', 'noun', '/ˈres.ɪ.pi/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (250, 1, 'công thức nấu ăn', 'Nấu nướng', 'My grandmother taught me her traditional soup recipe.', 'follow a recipe, recipe book');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (250, 10);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (251, 'sibling', 'noun', '/ˈsɪb.lɪŋ/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (251, 1, 'anh chị em ruột', 'Gia đình', 'I have two older siblings who both live in Ho Chi Minh City.', 'older sibling, sibling rivalry');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (251, 11);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (252, 'delighted', 'adjective', '/dɪˈlaɪ.tɪd/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (252, 1, 'rất vui mừng, hài lòng', 'Cảm xúc tích cực', 'Residents were delighted to hear that the new playground will open soon.', 'be delighted to + V, delighted with');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (252, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (252, 'SYNONYM', 'very pleased', 'Delighted là tính từ mạnh, dùng phổ biến trong Reading/Listening.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (253, 'anxious', 'adjective', '/ˈæŋk.ʃəs/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (253, 1, 'lo lắng, bồn chồn', 'Tâm lý, thi cử', 'Many candidates feel anxious before the Speaking test.', 'feel anxious about, anxious moment');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (253, 11);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (253, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (253, 'SYNONYM', 'worried', 'Anxious mang sắc thái lo âu mạnh hơn một chút.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (254, 'generous', 'adjective', '/ˈdʒen.ər.əs/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (254, 1, 'hào phóng, rộng lượng', 'Tính cách', 'Our neighbours are very generous and often share fruit from their garden.', 'generous person, generous offer');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (254, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (254, 'ANTONYM', 'mean', 'Mean/stingy = keo kiệt.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (255, 'apologise', 'verb', '/əˈpɒl.ə.dʒaɪz/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (255, 1, 'xin lỗi', 'Giao tiếp, email', 'Paula called to apologise for changing the meeting time at short notice.', 'apologise for + V-ing, apologise to someone');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (255, 11);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (255, 2);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (256, 'landlord', 'noun', '/ˈlænd.lɔːd/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (256, 1, 'chủ nhà cho thuê', 'Thuê nhà', 'We contacted the landlord to repair the broken air conditioner.', 'contact the landlord, friendly landlord');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (256, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (256, 'ANTONYM', 'tenant', 'Tenant = người thuê nhà.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (257, 'suburb', 'noun', '/ˈsʌb.ɜːb/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (257, 1, 'vùng ngoại ô', 'Đô thị, nhà ở', 'Living in the suburbs is quieter, though the commute takes longer.', 'live in the suburbs, quiet suburb');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (257, 12);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (258, 'spacious', 'adjective', '/ˈspeɪ.ʃəs/', 'B2', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (258, 1, 'rộng rãi, thoáng đãng', 'Mô tả nhà cửa', 'Although the new flat is farther from the centre, it is much more spacious.', 'spacious room, spacious flat');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (258, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (258, 'ANTONYM', 'cramped', 'Cramped = chật chội.');
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (259, 'facilities', 'noun', '/fəˈsɪl.ə.tiz/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (259, 1, 'cơ sở vật chất, tiện nghi', 'Đô thị, trường học', 'The university campus has modern sports facilities and a quiet library.', 'sports facilities, public facilities');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (259, 12);
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (259, 9);
INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (260, 'cosy', 'adjective', '/ˈkəʊ.zi/', 'B1', 'PUBLISHED', 'Curated from 12 Aptis Topics');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (260, 1, 'ấm cúng, dễ chịu', 'Mô tả phòng, quán nhỏ', 'Our living room is small, but the warm lighting makes it very cosy.', 'cosy flat, cosy atmosphere');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (260, 12);

-- 5. Question Groups & Comprehensive Topic-based Question Bank (All 5 Skills)
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (201, 'READING', 1, 'Reading Part 1 (Bộ 1): Giới từ, cụm cố định & ngữ cảnh', 'Hoàn thành 5 câu ngắn bằng cách chọn từ đúng về giới từ và collocation phổ biến trong Aptis.', NULL, NULL, 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (202, 'READING', 1, 'Reading Part 1 (Bộ 2): Ngữ cảnh, lịch sự & văn phong', 'Hoàn thành 5 câu ngắn về chọn từ theo ngữ cảnh và cấu trúc lịch sự trong email/giao tiếp.', NULL, NULL, 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (203, 'READING', 2, 'Reading Part 2 (Chủ đề 1): Making Pancakes', 'Câu 1 (cố định): Making pancakes is easy and fun.', NULL, NULL, 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (204, 'READING', 2, 'Reading Part 2 (Chủ đề 2): Marie Curie', 'Câu 1 (cố định): Marie Curie was born in Poland in 1867.', NULL, NULL, 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (205, 'READING', 2, 'Reading Part 2 (Chủ đề 3): Getting Enough Sleep', 'Câu 1 (cố định): Many people find it difficult to get enough sleep.', NULL, NULL, 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (206, 'READING', 2, 'Reading Part 2 (Chủ đề 4): Tourism in Venice', 'Câu 1 (cố định): Venice is one of the most beautiful cities in the world.', NULL, NULL, 2, 'B2', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (207, 'READING', 3, 'Reading Part 3 (Chủ đề 1): Working from Home', 'A (Jenny, nhà thiết kế): I work at home three days a week. I save money on transport and I can start work as soon as I wake up. But I miss chatting with colleagues.

B (Raj, quản lý): I think employees are less productive at home. It is hard to check what they are doing, and teamwork suffers. I prefer everyone in the office.

C (Olivia, mẹ hai con): Working from home has changed my life. I can take my children to school and still do my job. I would never go back to an office five days a week.

D (Mark, thực tập sinh): I live in a tiny flat with noisy neighbours, so I cannot concentrate at home. The office is much quieter.', NULL, NULL, 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (208, 'READING', 3, 'Reading Part 3 (Chủ đề 2): Fast Food', 'A (Dr Kim, bác sĩ): Fast food is high in salt and fat, and it causes health problems. I tell my patients to limit it to once a month.

B (Linh, sinh viên): I eat it a lot because it is cheap and quick. When I have exams, I just do not have time to cook.

C (Carlos, đầu bếp): People say it is convenient, but a home-made meal can be ready in twenty minutes. Fast food companies should be honest about their ingredients.

D (Sophie, người mẹ): I let my kids have burgers on special occasions. If you never allow it, they just want it more.', NULL, NULL, 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (209, 'READING', 4, 'Reading Part 4 (Bài 1): Why Sleep Matters', 'Paragraph 1: A hundred years ago, people slept about nine hours a night on average. Today, many adults sleep fewer than seven. Scientists believe that this change began with the invention of electric light, which allowed people to stay active long after sunset.

Paragraph 2: Sleep is not simply a time when the body switches off. During the night, the brain moves through several stages. In the deepest stage, it cleans away waste and stores important memories, while in a lighter stage it processes emotions.

Paragraph 3: Babies need up to fourteen hours of sleep a day, while teenagers need around nine. Adults generally need seven or eight, and older people often sleep less deeply but still need a similar amount.

Paragraph 4: Tiredness costs more than most of us realise. Studies link poor sleep to car accidents, mistakes at work and even weight gain. Sleepy employees cost companies billions of dollars every year.

Paragraph 5: Many habits make sleep worse. Drinking coffee in the evening, eating a heavy meal late at night, and irregular timetables confuse the body''s clock.

Paragraph 6: Phones and tablets cause a special problem. The blue light from their screens tells the brain that it is still daytime, so it produces less of the hormone that makes us sleepy.

Paragraph 7: The good news is that small changes help. Going to bed at the same time every night and switching off devices an hour before sleep can improve sleep within two weeks.', NULL, NULL, 2, 'B2', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (210, 'READING', 4, 'Reading Part 4 (Bài 2): The Story of Coffee', 'Paragraph 1: According to an old legend, coffee was discovered in Ethiopia by a goat herder called Kaldi around the ninth century. He noticed that his goats became very lively after eating red berries.

Paragraph 2: In the seventeenth century, Venetian traders brought coffee to Europe. At first, some church leaders opposed it, but soon coffee houses opened in Venice, Paris and London.

Paragraph 3: These coffee houses became places where people met to read newspapers, discuss politics and do business. In London, they were nicknamed penny universities.

Paragraph 4: Today, coffee is grown in more than seventy countries, and people drink over two billion cups every day. Finland and Norway drink the most per person.

Paragraph 5: However, many farmers who grow coffee earn very little. Prices change from year to year, and fair trade schemes try to guarantee a minimum price.

Paragraph 6: Doctors disagree about coffee''s effects. Moderate amounts can improve concentration, but too much can cause anxiety, headaches and poor sleep.

Paragraph 7: Among young people, trends are changing. Cold coffee, plant-based milk and home brewing are increasingly popular, and many prefer small independent cafés.', NULL, NULL, 2, 'B2', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (211, 'LISTENING', 1, 'Listening Part 1: Số liệu, Giờ giấc, Giá tiền, Địa điểm & Thông báo', 'Nghe từng đoạn ngắn (tối đa 2 lượt ở chế độ thi) và chọn phương án chính xác. Chú ý các bẫy đổi ý và cộng/trừ.', NULL, 'Q1: You can reach me on 0161 482 7753.
Q2: Your booking reference is T, K, 4958.
Q3: On Sundays we open at half past ten and close at four.
Q4: The yoga class has moved to Thursday evenings, because Wednesday is a public holiday.
Q5: A single ticket costs £7.50, and a return is £12.
Q6: The room is £80 a night, but breakfast costs an extra £10.
Q7: Take the second turning on the right, and the museum is on your left, opposite the park.
Q8: The conference will be held at the Grand Hotel on Queen Street, not at the university.
Q9: Passengers for flight 702 are asked to go to gate 9, as gate 4 has been closed.
Q10: Due to bad weather, tomorrow''s football match has been postponed until next Wednesday.', 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (212, 'LISTENING', 2, 'Listening Part 2: 4 người nói về Sở thích & Thói quen mua sắm', 'Ghép mỗi người nói (Speaker 1–4) với lựa chọn phù hợp nhất (có 2 lựa chọn thừa). Lắng nghe từ đồng nghĩa thay vì từ giống hệt.', NULL, 'Bộ 1 (Hobbies): S1: I started painting after a stressful year; all my worries disappear. S2: I run every morning and climb stairs without getting out of breath. S3: Every Saturday my parents, brother and I bake together. S4: I watched online tutorials until I could play guitar.
Bộ 2 (Shopping): S1: I never go to the shop without a list. S2: I wait for the sales and bought a coat at 40% of the price. S3: Before buying a phone, I check five websites for the cheapest offer. S4: I love vintage shops; old furniture is cheaper and better for the planet.', 2, 'B1', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (213, 'LISTENING', 3, 'Listening Part 3: Hội thoại Nam – Nữ (Weekend Plans & Studying)', 'Nghe hội thoại giữa một người nam và một người nữ. Với mỗi nhận định, chọn Man, Woman hoặc Both.', NULL, 'Hội thoại 1 (Weekend): W: Picnic this weekend? M: Forecast says rain on Saturday, I''d rather go to the cinema. W: Film''s fine, but I want to be outdoors on Sunday. M: Good idea, Sunday is sunny so we can go to the lake. W: I''ll make sandwiches. M: I''ll bring the drinks.
Hội thoại 2 (Studying): M: I can''t concentrate at home because my brother plays music. W: Why don''t you study at the library? I go there every evening. M: Closes at 6? W: Open until 9 now. M: Brilliant, I''ll try it tomorrow. W: It''s really quiet, a great place to study.', 2, 'B2', 'PUBLISHED', 'Curated from Drive study materials');
INSERT INTO question_groups (id, skill, part_number, title, passage_text, audio_asset_id, audio_transcript, max_plays_exam, estimated_level, status, source_license) VALUES (214, 'LISTENING', 4, 'Listening Part 4: Bài nói dài — Thái độ, Ý định & Khuyến nghị', 'Nghe 4 bài nói ngắn (Tour Guide, Manager Voicemail, Sleep Lecture, Local News) và trả lời 2 câu hỏi cho mỗi bài.', NULL, 'Bài 1 (Tour Guide): Welcome to the old town. We''ll start at the cathedral, then walk to the market. Honestly, the market is my favourite part because you can try local cheese for free. We''ll finish by half past twelve.
Bài 2 (Manager Paula): I''m sorry for the short notice, but tomorrow''s team meeting has to start an hour earlier, at nine. Bring your sales reports—don''t worry if they''re not perfect, I just want a general idea.
Bài 3 (Lecture): Sleep is essential for storing memories. Instead of staying up all night before an exam, study earlier and get a full night''s sleep.
Bài 4 (Local News): Residents are pleased that the new playground will open next month, though some neighbours are worried about noise during construction.', 2, 'B2', 'PUBLISHED', 'Curated from Drive study materials');

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (201, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'By the time we got to the cinema, the film ______.', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (201, 'A', 'had started', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (201, 'B', 'started', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (201, 'C', 'starts', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (201, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (201, 'By the time + Quá khứ đơn -> mệnh đề chính chia Quá khứ hoàn thành (had + V3).', 'started không thể hiện hành động xảy ra trước.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (202, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'I ______ in this city since 2018.', 'B1', 'housing', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (202, 'A', 'live', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (202, 'B', 'lived', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (202, 'C', 'have lived', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (202, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (202, 'Có ''since 2018'' (kéo dài từ quá khứ đến hiện tại) -> Hiện tại hoàn thành.', 'lived chỉ dùng khi đã chuyển đi rồi.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (203, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Look at those dark clouds! It ______ rain soon.', 'B1', 'environment', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (203, 'A', 'will', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (203, 'B', 'is going to', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (203, 'C', 'would', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (203, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (203, 'Dự đoán có bằng chứng rõ ràng trước mắt (''Look at those dark clouds'') -> be going to.', 'will dùng cho dự đoán cảm tính không có bằng chứng trực tiếp.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (204, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'I will call you as soon as I ______ at the airport.', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (204, 'A', 'will arrive', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (204, 'B', 'arrived', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (204, 'C', 'arrive', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (204, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (204, 'Mệnh đề thời gian ''as soon as'' mang nghĩa tương lai luôn chia Hiện tại đơn, KHÔNG dùng will.', 'will arrive là bẫy phổ biến nhất của người học Việt Nam.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (205, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'She ______ dinner when the phone suddenly rang.', 'B1', 'food', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (205, 'A', 'cooked', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (205, 'B', 'was cooking', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (205, 'C', 'cooks', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (205, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (205, 'Hành động đang diễn ra trong quá khứ (was cooking) thì hành động khác xen vào (rang).', 'cooked diễn tả 2 việc nối tiếp nhau.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (206, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'The number of students enrolling this term ______ increased sharply.', 'B2', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (206, 'A', 'has', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (206, 'B', 'have', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (206, 'C', 'are', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (206, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (206, '''The number of + N(số nhiều)'' luôn chia động từ số ít (''has'').', 'Khác với ''A number of + N'' chia số nhiều.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (207, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Neither Tom nor his sisters ______ invited to the ceremony last week.', 'B2', 'family', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (207, 'A', 'was', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (207, 'B', 'were', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (207, 'C', 'is', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (207, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (207, 'Cấu trúc ''Neither A nor B'' chia động từ theo chủ ngữ gần nhất (''his sisters'' -> số nhiều quá khứ ''were'').', 'was chia theo Tom là sai quy tắc.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (208, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'The news about the scholarship results ______ very encouraging.', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (208, 'A', 'are', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (208, 'B', 'were', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (208, 'C', 'is', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (208, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (208, '''News'' là danh từ không đếm được dù có đuôi -s, luôn chia động từ số ít.', 'are/were là bẫy hình thức đuôi -s.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (209, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'By next June, we ______ all five modules of the Aptis course.', 'B2', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (209, 'A', 'will finish', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (209, 'B', 'will have finished', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (209, 'C', 'have finished', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (209, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (209, '''By + mốc tương lai'' (By next June) -> Tương lai hoàn thành (will have + V3).', 'will finish không nhấn mạnh sự hoàn tất trước mốc thời gian.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (210, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'I ______ this song! Could you turn up the volume?', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (210, 'A', 'am loving', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (210, 'B', 'love', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (210, 'C', 'loved', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (210, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (210, '''Love'' là động từ trạng thái (stative verb), không chia thì tiếp diễn.', 'am loving sai ngữ pháp chuẩn trong bài thi.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (211, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'English ______ in more than seventy countries around the world.', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (211, 'A', 'are spoken', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (211, 'B', 'is spoken', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (211, 'C', 'speaks', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (211, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (211, 'Sự thật hiện tại ở thể bị động với chủ ngữ số ít ''English'' -> is spoken.', 'speaks là chủ động; are spoken sai số.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (212, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'The children ______ by their grandmother after school every day.', 'B1', 'family', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (212, 'A', 'look after', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (212, 'B', 'is looked after', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (212, 'C', 'are looked after', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (212, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (212, 'Cụm động từ ''look after'' khi chuyển bị động giữ nguyên giới từ ''after'', chủ ngữ số nhiều -> are looked after.', 'is looked after sai số ít.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (213, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'The museum ______ thousands of visitors from 9 a.m. to 5 p.m.', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (213, 'A', 'welcomes', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (213, 'B', 'is welcomed', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (213, 'C', 'are welcomed', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (213, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (213, 'Bẫy chủ động: sau chỗ trống có tân ngữ trực tiếp ''thousands of visitors'' -> phải dùng chủ động ''welcomes''.', 'is welcomed là bẫy bị động.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (214, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'My laptop is slow, so I am going to have it ______ tomorrow.', 'B2', 'technology', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (214, 'A', 'repair', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (214, 'B', 'repaired', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (214, 'C', 'repairing', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (214, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (214, 'Cấu trúc nhờ vả (Causative): have + vật + V3 (''have it repaired'').', 'repair chỉ dùng với ''have + người + V''.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (215, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'A serious traffic accident ______ near the junction yesterday morning.', 'B2', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (215, 'A', 'was happened', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (215, 'B', 'happened', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (215, 'C', 'is happened', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (215, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (215, '''Happen'' là nội động từ (intransitive verb), TUYỆT ĐỐI không có dạng bị động.', 'was happened là lỗi kinh điển.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (216, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'The bridge ______ at the moment, so buses have to take another route.', 'B2', 'housing', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (216, 'A', 'is being repaired', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (216, 'B', 'is repairing', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (216, 'C', 'has repaired', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (216, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (216, 'Hiện tại tiếp diễn bị động: is/are + being + V3.', 'is repairing thiếu yếu tố bị động.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (217, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'All final assignments must ______ before Friday at noon.', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (217, 'A', 'submit', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (217, 'B', 'be submitting', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (217, 'C', 'be submitted', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (217, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (217, 'Bị động với Modal verb: modal + be + V3 (''must be submitted'').', 'submit là chủ động.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (218, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'He was made ______ for the damaged equipment.', 'B2', 'work', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (218, 'A', 'pay', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (218, 'B', 'to pay', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (218, 'C', 'paying', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (218, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (218, 'Động từ ''make'' ở chủ động bỏ ''to'' (made him pay), nhưng sang bị động BẮT BUỘC thêm ''to'' (was made to pay).', 'pay chỉ đúng ở câu chủ động.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (219, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'She is said ______ three foreign languages fluently.', 'B2', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (219, 'A', 'speaking', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (219, 'B', 'to speak', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (219, 'C', 'that she speaks', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (219, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (219, 'Bị động động từ tường thuật: S + is said + to V.', '''that she speaks'' chỉ dùng với chủ ngữ giả ''It is said that...''.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (220, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'When the new library rules ______ next month, students will be notified.', 'B2', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (220, 'A', 'will be introduced', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (220, 'B', 'are introduced', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (220, 'C', 'introduced', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (220, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (220, 'Mệnh đề thời gian ''When'' về tương lai dùng Hiện tại đơn bị động (''are introduced''), không dùng will be.', 'will be introduced sai quy tắc mệnh đề thời gian.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (221, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'You ______ pay now; you can pay when the course starts next month.', 'B1', 'shopping', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (221, 'A', 'mustn''t', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (221, 'B', 'don''t have to', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (221, 'C', 'can''t', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (221, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (221, '''don''t have to'' = không cần thiết. ''mustn''t'' = cấm tuyệt đối.', 'mustn''t làm sai nghĩa câu.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (222, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Unless you ______ earlier, you will miss the direct bus to the campus.', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (222, 'A', 'leave', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (222, 'B', 'don''t leave', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (222, 'C', 'will leave', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (222, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (222, '''Unless'' = ''If not'', nên không dùng thêm ''don''t'' và không dùng ''will'' trong mệnh đề điều kiện.', 'don''t leave bị phủ định kép.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (223, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'I wish I ______ more time to practise speaking before the exam.', 'B2', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (223, 'A', 'have', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (223, 'B', 'had', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (223, 'C', 'will have', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (223, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (223, 'Ước điều không có thật ở hiện tại: wish + Quá khứ đơn (''had'').', 'have/will have không dùng sau wish cho mong ước hiện tại.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (224, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Had I known about the schedule change, I ______ earlier.', 'B2', 'work', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (224, 'A', 'would leave', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (224, 'B', 'would have left', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (224, 'C', 'left', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (224, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (224, 'Đảo ngữ câu điều kiện loại 3 (''Had I known'' = If I had known) -> mệnh đề chính dùng ''would have + V3''.', 'would leave là loại 2.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (225, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'Could you give me ______ advice on how to improve my writing?', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (225, 'A', 'some', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (225, 'B', 'an', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (225, 'C', 'many', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (225, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (225, '''Advice'' là danh từ không đếm được -> dùng ''some'' (hoặc ''a piece of''), không dùng an/many.', 'an và many chỉ dùng cho danh từ đếm được.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (226, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'She is very good ______ explaining complex grammar rules simply.', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (226, 'A', 'in', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (226, 'B', 'on', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (226, 'C', 'at', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (226, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (226, 'Cụm tính từ cố định: ''good at + V-ing / N''.', 'in/on không đi với good trong nghĩa giỏi về việc gì.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (227, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'He apologised ______ arriving twenty minutes late for the meeting.', 'B1', 'work', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (227, 'A', 'for', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (227, 'B', 'about', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (227, 'C', 'of', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (227, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (227, 'Cụm động từ cố định: ''apologise for + V-ing / N''.', 'about là lỗi dịch từng từ sang tiếng Anh.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (228, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'We have very ______ milk left, so we cannot make pancakes today.', 'B2', 'food', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (228, 'A', 'few', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (228, 'B', 'a little', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (228, 'C', 'little', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (228, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (228, '''Milk'' không đếm được; nghĩa tiêu cực (không đủ để làm bánh) -> dùng ''little'' (không có ''a'').', 'few dùng cho đếm được; a little mang nghĩa tích cực đủ dùng.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (229, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', 'She suggested ______ a taxi because it was raining heavily.', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (229, 'A', 'to take', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (229, 'B', 'taking', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (229, 'C', 'take', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (229, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (229, 'Cấu trúc cố định: ''suggest + V-ing'' (không dùng suggest + to V).', 'to take là bẫy rất hay ra trong Aptis.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (230, NULL, 'GRAMMAR_VOCAB', 1, 'MCQ', '______ you mind if I opened the window? It is quite warm in here.', 'B1', 'housing', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (230, 'A', 'Will', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (230, 'B', 'Do', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (230, 'C', 'Would', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (230, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (230, 'Cấu trúc lịch sự với quá khứ giả định (''opened''): ''Would you mind if I + V2/ed?''', 'Do you mind đi với hiện tại đơn (''open'').');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (231, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''enormous'':', 'B1', 'housing', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (231, 'A', 'huge', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (231, 'B', 'tiny', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (231, 'C', 'quiet', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (231, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (231, 'enormous = huge (rất lớn). Từ này rất hay xuất hiện dưới dạng paraphrase trong Reading.', 'tiny = rất nhỏ.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (232, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''purchase'':', 'B2', 'shopping', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (232, 'A', 'sell', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (232, 'B', 'borrow', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (232, 'C', 'buy', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (232, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (232, 'purchase = buy (mua, sắc thái trang trọng).', 'borrow = mượn.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (233, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''exhausted'':', 'B1', 'health', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (233, 'A', 'very happy', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (233, 'B', 'very hungry', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (233, 'C', 'very tired', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (233, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (233, 'exhausted = very tired (kiệt sức).', 'starving mới là very hungry.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (234, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Đồng nghĩa] Chọn từ gần nghĩa nhất với ''vital'':', 'B2', 'health', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (234, 'A', 'useless', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (234, 'B', 'essential', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (234, 'C', 'optional', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (234, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (234, 'vital = essential / crucial (thiết yếu, cực kỳ quan trọng).', 'optional = tùy chọn.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (235, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Định nghĩa] A document that shows you have paid for something:', 'B1', 'shopping', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (235, 'A', 'recipe', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (235, 'B', 'refund', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (235, 'C', 'receipt', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (235, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (235, 'receipt = biên lai/hóa đơn thanh toán. Đừng nhầm với recipe (công thức nấu ăn).', 'refund = tiền hoàn lại.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (236, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Định nghĩa] A list of places you plan to visit on a journey:', 'B2', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (236, 'A', 'timetable', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (236, 'B', 'itinerary', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (236, 'C', 'souvenir', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (236, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (236, 'itinerary = lịch trình chi tiết của chuyến du lịch.', 'timetable = thời gian biểu tàu/xe/học.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (237, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Định nghĩa] A long period of time when there is little or no rain:', 'B2', 'environment', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (237, 'A', 'drought', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (237, 'B', 'flood', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (237, 'C', 'breeze', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (237, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (237, 'drought = hạn hán kéo dài.', 'flood = lũ lụt; breeze = gió nhẹ.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (238, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Ngữ cảnh] The meeting has been ______ until next Wednesday due to the storm.', 'B1', 'work', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (238, 'A', 'put off', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (238, 'B', 'put out', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (238, 'C', 'put away', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (238, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (238, 'put off = postpone (trì hoãn).', 'put out = dập lửa; put away = cất gọn.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (239, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Collocation] Please ______ your seat belt before the plane takes off.', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (239, 'A', 'lock', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (239, 'B', 'fasten', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (239, 'C', 'close', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (239, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (239, 'Collocation cố định: ''fasten your seat belt'' (thắt dây an toàn).', 'lock/close không đi với seat belt.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (240, NULL, 'GRAMMAR_VOCAB', 2, 'MCQ', '[Collocation] Could you ______ me a favour and check this email?', 'B1', 'community', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (240, 'A', 'make', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (240, 'B', 'give', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (240, 'C', 'do', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (240, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (240, 'Collocation cố định: ''do someone a favour'' (giúp ai một việc).', 'make a favour là lỗi dịch từ tiếng Việt.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (241, NULL, 'GRAMMAR_VOCAB', 2, 'MATCHING', '[Ghép từ đồng nghĩa Paraphrase cho Reading] Ghép từ gốc với cách diễn đạt tương đương:', '{"leftItems": [{"id": "P1", "text": "delighted"}, {"id": "P2", "text": "anxious"}, {"id": "P3", "text": "affordable"}, {"id": "P4", "text": "cease"}], "rightItems": [{"id": "M1", "text": "stop"}, {"id": "M2", "text": "very pleased"}, {"id": "M3", "text": "inexpensive"}, {"id": "M4", "text": "worried"}]}', 'B2', 'education', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (241, '{"pairs": {"P1": "M2", "P2": "M4", "P3": "M3", "P4": "M1"}}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (241, 'delighted = very pleased; anxious = worried; affordable = inexpensive; cease = stop.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (242, NULL, 'GRAMMAR_VOCAB', 2, 'MATCHING', '[Ghép Collocation theo chủ đề] Ghép động từ với danh từ tạo cụm từ tự nhiên:', '{"leftItems": [{"id": "C1", "text": "meet"}, {"id": "C2", "text": "apply for"}, {"id": "C3", "text": "raise"}, {"id": "C4", "text": "recover from"}], "rightItems": [{"id": "N1", "text": "an illness"}, {"id": "N2", "text": "a deadline"}, {"id": "N3", "text": "awareness"}, {"id": "N4", "text": "a scholarship"}]}', 'B1', 'work', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (242, '{"pairs": {"C1": "N2", "C2": "N4", "C3": "N3", "C4": "N1"}}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (242, 'meet a deadline (kịp hạn), apply for a scholarship (xin học bổng), raise awareness (nâng cao nhận thức), recover from an illness (hồi phục sau bệnh).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (243, 201, 'READING', 1, 'MCQ', 'We have run ______ milk, so I will go to the corner shop.', 'B1', 'food', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (243, 'A', 'away', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (243, 'B', 'out of', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (243, 'C', 'off', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (243, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (243, '''run out of + N'' = hết sạch thứ gì đó.', 'run away = bỏ trốn.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (244, 201, 'READING', 1, 'MCQ', 'I am looking ______ my keys. Have you seen them on the table?', 'B1', 'housing', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (244, 'A', 'after', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (244, 'B', 'at', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (244, 'C', 'for', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (244, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (244, '''look for'' = tìm kiếm; ''look after'' = chăm sóc.', 'look after sai nghĩa.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (245, 201, 'READING', 1, 'MCQ', 'The hotel near the station was very ______, so we could not sleep well.', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (245, 'A', 'noisy', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (245, 'B', 'noise', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (245, 'C', 'noisily', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (245, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (245, 'Sau ''was very'' cần tính từ -> ''noisy''.', 'noise là danh từ; noisily là trạng từ.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (246, 201, 'READING', 1, 'MCQ', 'We decided ______ the picnic because the weather forecast predicted a storm.', 'B1', 'environment', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (246, 'A', 'cancel', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (246, 'B', 'to cancel', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (246, 'C', 'cancelling', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (246, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (246, '''decide + to V'' (quyết định làm gì).', 'cancelling không đi sau decide.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (247, 201, 'READING', 1, 'MCQ', 'She asked me ______ I preferred tea or coffee.', 'B1', 'food', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (247, 'A', 'whether', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (247, 'B', 'that', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (247, 'C', 'what', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (247, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (247, 'Câu hỏi gián tiếp dạng lựa chọn (or) dùng ''whether'' hoặc ''if''.', 'that không dùng cho câu hỏi có lựa chọn.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (248, 202, 'READING', 1, 'MCQ', 'I need to ______ my speaking skills before the Aptis exam next month.', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (248, 'A', 'raise', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (248, 'B', 'increase', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (248, 'C', 'improve', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (248, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (248, 'Collocation chuẩn: ''improve skills''.', 'increase dùng cho số lượng/tỷ lệ.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (249, 202, 'READING', 1, 'MCQ', 'The documentary was so ______ that half the audience fell asleep.', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (249, 'A', 'boring', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (249, 'B', 'bored', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (249, 'C', 'bore', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (249, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (249, 'Tính từ đuôi -ing (''boring'') mô tả tính chất của bộ phim; -ed (''bored'') mô tả cảm xúc con người.', 'bored sai đối tượng.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (250, 202, 'READING', 1, 'MCQ', 'I am afraid I cannot attend the meeting. I ______ visit my grandmother.', 'B1', 'family', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (250, 'A', 'will to', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (250, 'B', 'have to', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (250, 'C', 'must to', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (250, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (250, '''have to + V'' diễn tả sự bắt buộc; không có ''will to'' hay ''must to''.', 'Sau modal will/must không dùng ''to''.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (251, 202, 'READING', 1, 'MCQ', 'Dear Sir, I am writing ______ the office assistant vacancy advertised online.', 'B1', 'work', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (251, 'A', 'about', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (251, 'B', 'for', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (251, 'C', 'to', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (251, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (251, '''write about + chủ đề'' (hoặc ''regarding'').', 'write to + người nhận.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (252, 202, 'READING', 1, 'MCQ', 'It is very warm in this study room. Could you ______ the window?', 'B1', 'housing', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (252, 'A', 'opened', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (252, 'B', 'opening', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (252, 'C', 'open', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (252, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (252, 'Sau động từ khuyết thiếu ''Could'' luôn dùng động từ nguyên mẫu không to -> ''open''.', 'opened/opening sai dạng.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (253, 203, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo thứ tự hợp lý sau câu 1 (''Making pancakes is easy and fun.''):', '{"items": [{"id": "A", "text": "Finally, pour the mixture into a hot pan and cook each side for a minute."}, {"id": "B", "text": "First, mix flour, eggs and milk in a large bowl."}, {"id": "C", "text": "Serve them with fruit or honey."}, {"id": "D", "text": "Then stir until there are no lumps."}, {"id": "E", "text": "You only need a few simple ingredients."}]}', 'B1', 'food', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (253, '{"order": ["E", "B", "D", "A", "C"]}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (253, 'Thứ tự: E (giới thiệu nguyên liệu) → B (First, trộn) → D (Then, khuấy) → A (Finally, đổ vào chảo) → C (phục vụ sau khi chín).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (254, 204, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E theo đúng trình tự cuộc đời Marie Curie sau câu 1:', '{"items": [{"id": "A", "text": "In 1903 she won the Nobel Prize in Physics."}, {"id": "B", "text": "As a young woman, she moved to Paris to study."}, {"id": "C", "text": "There she met Pierre Curie, and they got married."}, {"id": "D", "text": "Later, she won a second Nobel Prize, this time in Chemistry."}, {"id": "E", "text": "Her family was poor, but she was an excellent student."}]}', 'B1', 'education', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (254, '{"order": ["E", "B", "C", "A", "D"]}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (254, 'Thứ tự thời gian: E (tuổi thơ) → B (sang Paris) → C (''There'' chỉ Paris, gặp Pierre) → A (Nobel 1903) → D (''second Nobel Prize'' sau đó).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (255, 205, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E về cải thiện giấc ngủ sau câu 1:', '{"items": [{"id": "A", "text": "For example, avoid coffee after four in the afternoon."}, {"id": "B", "text": "Experts say that small changes in your routine can help."}, {"id": "C", "text": "You should also switch off your phone an hour before bed."}, {"id": "D", "text": "Following these tips, most people sleep better within two weeks."}, {"id": "E", "text": "Try to go to bed at the same time every night."}]}', 'B1', 'health', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (255, '{"order": ["B", "A", "C", "E", "D"]}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (255, 'B (giới thiệu giải pháp chuyên gia) → A (For example) → C (also) → E (thêm thói quen) → D (kết quả ''Following these tips'').');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (256, 206, 'READING', 2, 'ORDERING', 'Sắp xếp 5 câu A–E về du lịch ở Venice sau câu 1:', '{"items": [{"id": "A", "text": "However, the huge number of visitors causes serious problems."}, {"id": "B", "text": "It is built on more than a hundred small islands."}, {"id": "C", "text": "Every year, millions of tourists come to see its canals and palaces."}, {"id": "D", "text": "Local people say that the city is becoming too crowded and expensive."}, {"id": "E", "text": "As a result, the city is now planning to limit the number of daily visitors."}]}', 'B2', 'travel', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (256, '{"order": ["B", "C", "A", "D", "E"]}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (256, 'B (đặc điểm địa lý) → C (hàng triệu du khách đến) → A (However, mặt trái) → D (chi tiết vấn đề) → E (As a result, biện pháp).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (257, 207, 'READING', 3, 'MATCHING', 'Ghép 7 ý kiến sau với đúng người nói (A: Jenny, B: Raj, C: Olivia, D: Mark):', '{"leftItems": [{"id": "Q1", "text": "1. It is hard to supervise employees who work remotely."}, {"id": "Q2", "text": "2. Remote working helps parents manage family life."}, {"id": "Q3", "text": "3. Travel costs are reduced."}, {"id": "Q4", "text": "4. A home can be too noisy to work well."}, {"id": "Q5", "text": "5. The company of colleagues is missed."}, {"id": "Q6", "text": "6. Teamwork is weaker outside the office."}, {"id": "Q7", "text": "7. Working five days a week in an office would not be acceptable."}], "rightItems": [{"id": "A", "text": "A — Jenny (Nhà thiết kế)"}, {"id": "B", "text": "B — Raj (Quản lý)"}, {"id": "C", "text": "C — Olivia (Mẹ hai con)"}, {"id": "D", "text": "D — Mark (Thực tập sinh)"}]}', 'B1', 'work', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (257, '{"pairs": {"Q1": "B", "Q2": "C", "Q3": "A", "Q4": "D", "Q5": "A", "Q6": "B", "Q7": "C"}}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (257, 'Raj (B) nói ''hard to check'' & ''teamwork suffers'' (Q1, Q6). Olivia (C) nói đón con & không quay lại 5 ngày văn phòng (Q2, Q7). Jenny (A) tiết kiệm tiền đi lại & nhớ trò chuyện đồng nghiệp (Q3, Q5). Mark (D) phàn nàn hàng xóm ồn (Q4).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (258, 208, 'READING', 3, 'MATCHING', 'Ghép 7 ý kiến về Fast Food với đúng người nói (A: Dr Kim, B: Linh, C: Carlos, D: Sophie):', '{"leftItems": [{"id": "Q1", "text": "1. Eating fast food regularly is bad for your health."}, {"id": "Q2", "text": "2. Low prices make fast food attractive."}, {"id": "Q3", "text": "3. Cooking at home need not take long."}, {"id": "Q4", "text": "4. Children should be allowed fast food occasionally."}, {"id": "Q5", "text": "5. Companies should be clearer about what they use."}, {"id": "Q6", "text": "6. A lack of time leads to choosing quick meals."}, {"id": "Q7", "text": "7. People should rarely eat fast food."}], "rightItems": [{"id": "A", "text": "A — Dr Kim (Bác sĩ)"}, {"id": "B", "text": "B — Linh (Sinh viên)"}, {"id": "C", "text": "C — Carlos (Đầu bếp)"}, {"id": "D", "text": "D — Sophie (Người mẹ)"}]}', 'B1', 'food', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (258, '{"pairs": {"Q1": "A", "Q2": "B", "Q3": "C", "Q4": "D", "Q5": "C", "Q6": "B", "Q7": "A"}}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (258, 'Dr Kim (A): gây bệnh & giới hạn 1 lần/tháng (Q1, Q7). Linh (B): rẻ & thiếu thời gian mùa thi (Q2, Q6). Carlos (C): nấu nhà 20 phút & cần trung thực nguyên liệu (Q3, Q5). Sophie (D): cho con ăn dịp đặc biệt (Q4).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (259, 209, 'READING', 4, 'MATCHING', 'Ghép 7 đoạn văn (Paragraph 1–7) của bài ''Why Sleep Matters'' với đúng tiêu đề (có 1 tiêu đề thừa):', '{"leftItems": [{"id": "P1", "text": "Paragraph 1"}, {"id": "P2", "text": "Paragraph 2"}, {"id": "P3", "text": "Paragraph 3"}, {"id": "P4", "text": "Paragraph 4"}, {"id": "P5", "text": "Paragraph 5"}, {"id": "P6", "text": "Paragraph 6"}, {"id": "P7", "text": "Paragraph 7"}], "rightItems": [{"id": "A", "text": "A. The hidden cost of tiredness"}, {"id": "B", "text": "B. How the sleeping brain works"}, {"id": "C", "text": "C. Habits that disturb sleep"}, {"id": "D", "text": "D. The effect of screens"}, {"id": "E", "text": "E. Changes that anyone can make"}, {"id": "F", "text": "F. Sleep through history"}, {"id": "G", "text": "G. Sleep needs at different ages"}, {"id": "H", "text": "H. Why animals sleep upside down"}]}', 'B2', 'health', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (259, '{"pairs": {"P1": "F", "P2": "B", "P3": "G", "P4": "A", "P5": "C", "P6": "D", "P7": "E"}}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (259, 'P1-F (100 năm trước vs nay), P2-B (các giai đoạn não bộ), P3-G (nhu cầu theo độ tuổi), P4-A (tổn thất do mệt mỏi), P5-C (thói quen gây hại), P6-D (ánh sáng xanh màn hình), P7-E (thay đổi đơn giản). Tiêu đề H là tiêu đề thừa.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (260, 210, 'READING', 4, 'MATCHING', 'Ghép 7 đoạn văn (Paragraph 1–7) của bài ''The Story of Coffee'' với đúng tiêu đề (có 1 tiêu đề thừa):', '{"leftItems": [{"id": "P1", "text": "Paragraph 1"}, {"id": "P2", "text": "Paragraph 2"}, {"id": "P3", "text": "Paragraph 3"}, {"id": "P4", "text": "Paragraph 4"}, {"id": "P5", "text": "Paragraph 5"}, {"id": "P6", "text": "Paragraph 6"}, {"id": "P7", "text": "Paragraph 7"}], "rightItems": [{"id": "A", "text": "A. A legend about goats"}, {"id": "B", "text": "B. From drink to meeting place"}, {"id": "C", "text": "C. Coffee around the world today"}, {"id": "D", "text": "D. The problem of fair prices"}, {"id": "E", "text": "E. Health: benefits and risks"}, {"id": "F", "text": "F. How coffee reached Europe"}, {"id": "G", "text": "G. New trends among young drinkers"}, {"id": "H", "text": "H. Why tea is more popular in Asia"}]}', 'B2', 'food', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (260, '{"pairs": {"P1": "A", "P2": "F", "P3": "B", "P4": "C", "P5": "D", "P6": "E", "P7": "G"}}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (260, 'P1-A (truyền thuyết dê ở Ethiopia), P2-F (đến châu Âu), P3-B (nơi gặp gỡ ''penny universities''), P4-C (toàn cầu hiện nay), P5-D (giá công bằng cho nông dân), P6-E (lợi & hại sức khỏe), P7-G (xu hướng giới trẻ). Tiêu đề H là thừa.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (261, 211, 'LISTENING', 1, 'MCQ', '[Số điện thoại] What is the speaker''s phone number?', 'B1', 'technology', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (261, 'A', '0161 482 7753', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (261, 'B', '0161 842 7753', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (261, 'C', '0161 482 7735', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (261, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (261, 'Người nói đọc rõ ''0161 482 7753''.', 'Chú ý đảo cặp số 48/84 và 53/35.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (262, 211, 'LISTENING', 1, 'MCQ', '[Mã đặt chỗ] What is the booking reference?', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (262, 'A', 'TL4958', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (262, 'B', 'TK4958', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (262, 'C', 'TK4985', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (262, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (262, 'Mã đọc là T-K-4-9-5-8.', 'Phân biệt chữ K/L và 58/85.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (263, 211, 'LISTENING', 1, 'MCQ', '[Giờ mở cửa] What time does the library open on Sundays?', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (263, 'A', '11:30', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (263, 'B', '10:15', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (263, 'C', '10:30', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (263, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (263, '''half past ten'' = 10:30.', 'Đừng nhầm với quarter past ten (10:15).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (264, 211, 'LISTENING', 1, 'MCQ', '[Đổi lịch] Which day is the yoga class now?', 'B1', 'health', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (264, 'A', 'Tuesday', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (264, 'B', 'Wednesday', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (264, 'C', 'Thursday', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (264, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (264, 'Lớp chuyển sang thứ Năm (''moved to Thursday evenings'') vì thứ Tư nghỉ lễ.', 'Wednesday là bẫy ngày cũ.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (265, 211, 'LISTENING', 1, 'MCQ', '[Giá vé] How much is a return ticket?', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (265, 'A', '£7.50', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (265, 'B', '£12', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (265, 'C', '£15', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (265, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (265, 'Vé 1 chiều £7.50, vé khứ hồi (''return'') là £12.', '£7.50 là bẫy vé single.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (266, 211, 'LISTENING', 1, 'MCQ', '[Cộng chi phí] How much is one night with breakfast?', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (266, 'A', '£90', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (266, 'B', '£80', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (266, 'C', '£100', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (266, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (266, 'Phòng £80 + bữa sáng thêm £10 = £90.', '£80 chưa bao gồm bữa sáng.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (267, 211, 'LISTENING', 1, 'MCQ', '[Chỉ đường] Where is the museum?', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (267, 'A', 'next to the park', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (267, 'B', 'on the right', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (267, 'C', 'on the left, opposite the park', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (267, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (267, 'Rẽ phải lối thứ 2, bảo tàng ở bên trái, đối diện công viên.', '''on the right'' là hướng rẽ, không phải vị trí bảo tàng.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (268, 211, 'LISTENING', 1, 'MCQ', '[Địa điểm] Where will the conference be held?', 'B1', 'work', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (268, 'A', 'the university', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (268, 'B', 'the Grand Hotel', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (268, 'C', 'the town hall', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (268, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (268, 'Hội nghị tổ chức tại Grand Hotel, KHÔNG phải ở trường đại học (''not at the university'').', 'university là phương án bị phủ định.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (269, 211, 'LISTENING', 1, 'MCQ', '[Thông báo sân bay] Where should passengers for flight 702 go?', 'B1', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (269, 'A', 'gate 9', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (269, 'B', 'gate 4', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (269, 'C', 'gate 7', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (269, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (269, 'Hành khách chuyển sang cổng 9 vì cổng 4 đã đóng.', 'gate 4 là cổng cũ bị đóng.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (270, 211, 'LISTENING', 1, 'MCQ', '[Hoãn sự kiện] What has happened to the football match?', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (270, 'A', 'it is cancelled', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (270, 'B', 'it is tomorrow evening', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (270, 'C', 'it is moved to next Wednesday', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (270, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (270, '''postponed until next Wednesday'' = dời sang thứ Tư tuần sau.', 'Không bị hủy hoàn toàn (cancelled).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (271, 212, 'LISTENING', 2, 'MATCHING', '[Part 2 - Hobbies] Ghép mỗi người nói với lý do họ thích sở thích của mình (thừa 2 lựa chọn):', '{"leftItems": [{"id": "S1", "text": "Speaker 1"}, {"id": "S2", "text": "Speaker 2"}, {"id": "S3", "text": "Speaker 3"}, {"id": "S4", "text": "Speaker 4"}], "rightItems": [{"id": "A", "text": "A. It helps me relax"}, {"id": "B", "text": "B. I do it with my family"}, {"id": "C", "text": "C. It keeps me fit"}, {"id": "D", "text": "D. It saves me money"}, {"id": "E", "text": "E. I learned it online"}, {"id": "F", "text": "F. It is a way to meet people"}]}', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (271, '{"pairs": {"S1": "A", "S2": "C", "S3": "B", "S4": "E"}}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (271, 'S1-A (vẽ giúp tan biến lo âu), S2-C (chạy bộ khỏe hơn), S3-B (làm bánh cùng gia đình), S4-E (tự học guitar qua video online).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, status) VALUES (272, 212, 'LISTENING', 2, 'MATCHING', '[Part 2 - Shopping Habits] Ghép mỗi người nói với thói quen mua sắm của họ (thừa 2 lựa chọn):', '{"leftItems": [{"id": "S1", "text": "Speaker 1"}, {"id": "S2", "text": "Speaker 2"}, {"id": "S3", "text": "Speaker 3"}, {"id": "S4", "text": "Speaker 4"}], "rightItems": [{"id": "A", "text": "A. I compare prices online first"}, {"id": "B", "text": "B. I only buy things on sale"}, {"id": "C", "text": "C. I shop with friends"}, {"id": "D", "text": "D. I make a list"}, {"id": "E", "text": "E. I buy second-hand"}, {"id": "F", "text": "F. I shop when I am bored"}]}', 'B1', 'shopping', 'PUBLISHED');
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (272, '{"pairs": {"S1": "D", "S2": "B", "S3": "A", "S4": "E"}}', FALSE);
INSERT INTO explanations (question_id, explanation_vi) VALUES (272, 'S1-D (lập danh sách), S2-B (chờ giảm giá), S3-A (so sánh 5 trang web), S4-E (mua đồ cũ ở vintage shops).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (273, 213, 'LISTENING', 3, 'MCQ', '[Weekend Plans] Who says the weather on Saturday is a problem?', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (273, 'A', 'Man', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (273, 'B', 'Woman', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (273, 'C', 'Both', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (273, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (273, 'Chỉ người nam nhắc dự báo mưa thứ Bảy.', 'Người nữ muốn dã ngoại.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (274, 213, 'LISTENING', 3, 'MCQ', '[Weekend Plans] Who wants to spend time outside on Sunday?', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (274, 'A', 'Man', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (274, 'B', 'Woman', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (274, 'C', 'Both', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (274, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (274, 'Người nữ nói ''I''d like to do something outdoors on Sunday''.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (275, 213, 'LISTENING', 3, 'MCQ', '[Weekend Plans] Who agrees that a trip to the lake on Sunday is a good idea?', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (275, 'A', 'Man', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (275, 'B', 'Woman', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (275, 'C', 'Both', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (275, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (275, 'Người nam đề xuất đi hồ và người nữ đáp ''Great!''.', 'Cả hai đều đồng ý.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (276, 213, 'LISTENING', 3, 'MCQ', '[Weekend Plans] Who will bring the drinks?', 'B1', 'hobbies', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (276, 'A', 'Man', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (276, 'B', 'Woman', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (276, 'C', 'Both', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (276, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (276, 'Người nam nói ''I''ll bring the drinks'', người nữ làm sandwiches.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (277, 213, 'LISTENING', 3, 'MCQ', '[Studying] Who says noise at home is a problem?', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (277, 'A', 'Man', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (277, 'B', 'Woman', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (277, 'C', 'Both', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (277, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (277, 'Người nam phàn nàn em trai bật nhạc cả ngày ở nhà.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (278, 213, 'LISTENING', 3, 'MCQ', '[Studying] Who studies at the library every evening?', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (278, 'A', 'Man', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (278, 'B', 'Woman', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (278, 'C', 'Both', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (278, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (278, 'Người nữ nói ''I go there every evening''.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (279, 213, 'LISTENING', 3, 'MCQ', '[Studying] Who thinks the library is a good place to study?', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (279, 'A', 'Man', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (279, 'B', 'Woman', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (279, 'C', 'Both', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (279, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (279, 'Người nữ khen ''a great place to study'', người nam đáp ''Brilliant, I''ll try it tomorrow''.', 'Cả hai đồng thuận.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (280, 213, 'LISTENING', 3, 'MCQ', '[Studying] Who will try a new study routine tomorrow?', 'B1', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (280, 'A', 'Man', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (280, 'B', 'Woman', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (280, 'C', 'Both', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (280, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (280, 'Người nam nói ''I''ll try it tomorrow''.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (281, 214, 'LISTENING', 4, 'MCQ', '[Bài 1 - Tour Guide] What does the guide say about the market?', 'B2', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (281, 'A', 'It is closed', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (281, 'B', 'It is boring', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (281, 'C', 'It is her favourite part', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (281, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (281, 'Hướng dẫn viên nói ''Honestly, the market is my favourite part''.', 'Từ ''narrow and crowded'' mô tả đường phố, không phải lời chê chợ.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (282, 214, 'LISTENING', 4, 'MCQ', '[Bài 1 - Tour Guide] When will the walking tour finish?', 'B2', 'travel', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (282, 'A', 'At noon', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (282, 'B', 'At half past twelve', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (282, 'C', 'At one o''clock', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (282, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (282, 'Kết thúc lúc ''half past twelve'' (12:30).', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (283, 214, 'LISTENING', 4, 'MCQ', '[Bài 2 - Manager Voicemail] Why is Paula calling her team?', 'B2', 'work', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (283, 'A', 'To apologise for a schedule change', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (283, 'B', 'To cancel the meeting', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (283, 'C', 'To praise the sales team', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (283, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (283, 'Paula xin lỗi vì báo gấp việc họp sớm hơn 1 tiếng.', 'Cuộc họp không bị hủy mà dời lên 9 giờ.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (284, 214, 'LISTENING', 4, 'MCQ', '[Bài 2 - Manager Voicemail] What does Paula want from the sales reports?', 'B2', 'work', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (284, 'A', 'Perfect final reports', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (284, 'B', 'A new timetable', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (284, 'C', 'A general idea of sales', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (284, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (284, 'Cô nói ''don''t worry if they''re not perfect, I just want a general idea''.', 'Bẫy từ ''perfect'' bị phủ định.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (285, 214, 'LISTENING', 4, 'MCQ', '[Bài 3 - Lecture] What is the speaker''s main point about sleep?', 'B2', 'health', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (285, 'A', 'Exams are too difficult', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (285, 'B', 'Sleep helps store memories', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (285, 'C', 'Students sleep too much', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (285, '{"optionKey": "B"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (285, 'Giảng viên nhấn mạnh giấc ngủ rất quan trọng để lưu giữ trí nhớ.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (286, 214, 'LISTENING', 4, 'MCQ', '[Bài 3 - Lecture] What does the speaker recommend before an exam?', 'B2', 'education', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (286, 'A', 'Study earlier and get a full night''s sleep', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (286, 'B', 'Stay up all night revising', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (286, 'C', 'Stop studying completely', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (286, '{"optionKey": "A"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (286, 'Khuyên học sớm hơn và ngủ đủ giấc thay vì thức trắng đêm.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (287, 214, 'LISTENING', 4, 'MCQ', '[Bài 4 - Local News] How do residents generally feel about the new playground?', 'B2', 'community', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (287, 'A', 'Worried', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (287, 'B', 'Indifferent', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (287, 'C', 'Pleased', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (287, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (287, 'Bản tin nêu ''Residents are pleased that the new playground will open''.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, status) VALUES (288, 214, 'LISTENING', 4, 'MCQ', '[Bài 4 - Local News] What worries some neighbours?', 'B2', 'housing', 'PUBLISHED');
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (288, 'A', 'The construction cost', 1);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (288, 'B', 'Extra traffic', 2);
INSERT INTO question_options (question_id, option_key, option_text, sort_order) VALUES (288, 'C', 'Noise during construction', 3);
INSERT INTO answer_keys (question_id, correct_payload_json, case_sensitive) VALUES (288, '{"optionKey": "C"}', FALSE);
INSERT INTO explanations (question_id, explanation_vi, distractor_notes_vi) VALUES (288, 'Một số hàng xóm lo ngại về tiếng ồn trong quá trình thi công.', '');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (289, NULL, 'WRITING', 1, 'WRITING', 'Writing Part 1 (3 phút — Trả lời 1–3 từ cho mỗi tin nhắn):
Bạn đăng ký tài khoản mua sắm trực tuyến. Trả lời ngắn 5 tin nhắn:
1. What is your first name?
2. Which city do you live in?
3. What is your favourite thing to buy?
4. How do you usually pay?
5. Which day do you prefer for delivery?', 'B1', 'shopping', 5, 25, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (289, 'Trả lời trực tiếp từng thông tin bằng 1–3 từ (ví dụ: 1. Mai; 2. Hanoi; 3. Shoes; 4. Credit card; 5. Friday). Không cần viết câu dài.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (290, NULL, 'WRITING', 2, 'WRITING', 'Writing Part 2 (7 phút — 20 đến 30 từ):
Bạn vừa đăng ký tham gia một câu lạc bộ chạy bộ (Running Club). Hãy viết một đoạn ngắn giới thiệu tần suất chạy bộ của bạn và lý do bạn muốn tham gia câu lạc bộ.', 'B1', 'hobbies', 20, 30, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (290, 'Viết 2–3 câu hoàn chỉnh, giữ gọn 20–30 từ. Mẫu tham khảo: ''I run three times a week, usually five kilometres in the evening. I want to join your club because running with others is more fun and motivating.''');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (291, NULL, 'WRITING', 2, 'WRITING', 'Writing Part 2 (7 phút — 20 đến 30 từ):
Bạn tham gia nhóm trao đổi ngôn ngữ (Language Exchange Group). Hãy giới thiệu ngắn gọn điều bạn có thể giúp mọi người và kỹ năng bạn muốn luyện tập.', 'B1', 'education', 20, 30, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (291, 'Mẫu tham khảo (25 từ): ''I am a native Vietnamese speaker and I am learning English. I can help you with Vietnamese in exchange for conversation practice twice a week.''');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (292, NULL, 'WRITING', 3, 'WRITING', 'Writing Part 3 (10 phút — 30 đến 40 từ mỗi câu — Diễn đàn Technology):
1. How do you use technology at work or university?
2. Do you think people rely on technology too much?
3. What new electronic device would you like to buy and why?', 'B1', 'technology', 90, 130, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (292, 'Trả lời đủ 3 câu với giọng thân mật tự nhiên, mỗi câu 2–3 câu ngắn (ý kiến + lý do + ví dụ).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (293, NULL, 'WRITING', 4, 'WRITING', 'Writing Part 4 (30 phút — Chủ đề Công viên thu phí vào cổng):
Thành phố thông báo sẽ thu phí vào cổng Công viên Trung tâm từ tháng sau.
• Email 1 (Thân mật cho bạn — 40 đến 50 từ): Kể lại tin này, bày tỏ cảm xúc và hỏi bạn có nên cùng ký kiến nghị không.
• Email 2 (Trang trọng gửi Ban quản lý — 120 đến 150 từ): Phản đối lịch sự với 2 lý do rõ ràng và đề xuất giải pháp thay thế.', 'B2', 'community', 160, 210, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (293, 'Phân biệt rõ Register: Email 1 dùng Hi [Name], từ rút gọn; Email 2 dùng Dear Sir or Madam ... Yours faithfully, không viết tắt, đủ 4 đoạn.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (294, NULL, 'WRITING', 4, 'WRITING', 'Writing Part 4 (30 phút — Chủ đề Bỏ tuyến xe buýt số 12):
Công ty vận tải công cộng dự định hủy tuyến xe buýt số 12 nối khu dân cư của bạn với trung tâm.
• Email 1 (Thân mật cho bạn — 40 đến 50 từ): Chia sẻ sự bất tiện khi đi học/đi làm và hỏi ý kiến bạn.
• Email 2 (Trang trọng gửi Giám đốc vận tải — 120 đến 150 từ): Phản ánh ảnh hưởng tới người đi làm & người lớn tuổi, đề xuất giảm tần suất thay vì hủy hoàn toàn.', 'B2', 'travel', 160, 210, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (294, 'Áp dụng khung 4 đoạn email trang trọng; chú ý lỗi ngữ pháp người Việt (không dùng ''I am agree'', ''depends of'').');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (295, NULL, 'SPEAKING', 1, 'SPEAKING', 'Speaking Part 1 — Neighbours (30 giây/câu):
1. Do you know your neighbours well?
2. What do you do when you need help from a neighbour?
3. What makes a good neighbour?', 'B1', 'community', 5, 30, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (295, 'Gợi ý từ vựng: friendly, respect privacy, borrow, quiet, community. Áp dụng công thức: Trả lời thẳng -> Lý do -> Ví dụ -> Kết ngắn.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (296, NULL, 'SPEAKING', 1, 'SPEAKING', 'Speaking Part 1 — Social Media (30 giây/câu):
1. Which social media platforms do you use most?
2. How much time do you spend on them each day?
3. Is social media good for friendships?', 'B1', 'technology', 5, 30, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (296, 'Gợi ý từ vựng: keep in touch, share photos, addictive, in moderation. Nêu cả mặt tốt và mặt hạn chế ở câu 3.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (297, NULL, 'SPEAKING', 2, 'SPEAKING', 'Speaking Part 2 — Describe a Picture & Relate (45 giây/câu):
[Tình huống ảnh: Bác sĩ mặc áo blouse trắng đang đo huyết áp và mỉm cười với bệnh nhân tại phòng khám]
1. Describe the picture.
2. Tell me about the last time you visited a doctor.
3. Do you think people look after their health enough?', 'B1', 'health', 5, 45, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (297, 'Tả tranh theo 5 bước (Where -> Who -> Action in Present Continuous -> Details -> Feeling). Câu 2 kể trải nghiệm cụ thể; Câu 3 nêu quan điểm + 2 lý do.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (298, NULL, 'SPEAKING', 2, 'SPEAKING', 'Speaking Part 2 — Describe a Picture & Relate (45 giây/câu):
[Tình huống ảnh: Nhóm tình nguyện viên đeo găng tay đang thu gom chai nhựa trên bãi biển]
1. Describe the picture.
2. Have you ever taken part in volunteer work?
3. Why do some people choose not to volunteer?', 'B1', 'environment', 5, 45, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (298, 'Dùng ''In the foreground...'', ''They look tired but proud of their work''. Liên hệ bản thân tự nhiên ở câu 2 và 3.');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (299, NULL, 'SPEAKING', 3, 'SPEAKING', 'Speaking Part 3 — Compare Two Pictures (45 giây/câu):
[Ảnh 1: Sinh viên học trực tuyến một mình tại nhà với laptop | Ảnh 2: Giáo viên đang giảng bài trước lớp học đông sinh viên]
1. Compare the two pictures.
2. Who would prefer each way of learning?
3. Which method do you think is more effective?', 'B2', 'education', 5, 45, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (299, 'Dùng ''Both pictures show...'', ''whereas'', ''The main difference is...''. Cân bằng ưu điểm linh hoạt (online) vs tương tác xã hội (lớp học).');
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (300, NULL, 'SPEAKING', 4, 'SPEAKING', 'Speaking Part 4 — Abstract Topic: Travel (1 phút nháp, 2 phút nói trọn 3 câu):
1. Tell me about a memorable trip you have taken.
2. Why do people say that travel broadens the mind?
3. Is tourism always good for local communities?', 'B2', 'travel', 60, 120, 'PUBLISHED');
INSERT INTO explanations (question_id, explanation_vi) VALUES (300, 'Trong 1 phút nháp chỉ ghi 3 từ khóa/câu. Chia ~40 giây mỗi câu và dùng từ chuyển ý (Firstly / Moving on / Finally).');

-- 6. Topic-based Practice Exams for All 5 Skills
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (201, 'GV-TENSES-01', 'Grammar: 12 Thì & Hòa hợp Chủ-Vị (10 câu bẫy)', 'Luyện chuyên sâu 12 thì, bẫy mệnh đề thời gian và hòa hợp chủ ngữ – động từ theo tài liệu Grammar Key.', 'GRAMMAR_VOCAB', 'PART_PRACTICE', 'B1', 10, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (201, 201, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (201, 201, 1, '12 Thì & Hòa hợp Chủ-Vị', 'Đọc trọn câu, xác định tín hiệu thời gian và loại phương án bẫy.', 10, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 201, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 202, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 203, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 204, 1, 4);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 205, 1, 5);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 206, 1, 6);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 207, 1, 7);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 208, 1, 8);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 209, 1, 9);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (201, 210, 1, 10);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (202, 'GV-PASSIVE-01', 'Grammar: Câu Chủ động & Bị động + Dạng đặc biệt (10 câu)', 'Thực hành bị động các thì, causative (have sth done), động từ tường thuật và bẫy nội động từ.', 'GRAMMAR_VOCAB', 'PART_PRACTICE', 'B2', 10, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (202, 202, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (202, 202, 1, 'Chủ động & Bị động nâng cao', 'Kiểm tra tân ngữ sau chỗ trống và cảnh giác nội động từ (happen, arrive...).', 10, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 211, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 212, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 213, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 214, 1, 4);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 215, 1, 5);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 216, 1, 6);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 217, 1, 7);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 218, 1, 8);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 219, 1, 9);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (202, 220, 1, 10);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (203, 'GV-MIXED-01', 'Grammar: Điều kiện, Modal, Giới từ & Lượng từ (10 câu)', 'Tổng hợp câu điều kiện 1–3/đảo ngữ, unless, wish, modals, giới từ cố định và danh từ không đếm được.', 'GRAMMAR_VOCAB', 'PART_PRACTICE', 'B2', 10, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (203, 203, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (203, 203, 1, 'Ngữ pháp tổng hợp B1–B2', 'Áp dụng quy trình 30 giây/câu.', 10, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 221, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 222, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 223, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 224, 1, 4);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 225, 1, 5);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 226, 1, 6);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 227, 1, 7);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 228, 1, 8);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 229, 1, 9);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (203, 230, 1, 10);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (204, 'VOCAB-12TOPICS-01', 'Vocabulary: Đồng nghĩa, Định nghĩa, Ngữ cảnh & Collocation (12 câu)', 'Bao phủ 12 topic cốt lõi gồm trắc nghiệm từ vựng, ghép Paraphrase Reading và ghép Collocation.', 'GRAMMAR_VOCAB', 'PART_PRACTICE', 'B1', 12, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (204, 204, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (204, 204, 2, 'Từ vựng theo 4 dạng đề Aptis', 'Chọn đáp án đúng theo ngữ cảnh và ghép cặp chính xác.', 12, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 231, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 232, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 233, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 234, 1, 4);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 235, 1, 5);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 236, 1, 6);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 237, 1, 7);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 238, 1, 8);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 239, 1, 9);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 240, 1, 10);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 241, 1, 11);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (204, 242, 1, 12);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (205, 'RD-PART1-01', 'Reading Part 1: Chọn từ theo ngữ cảnh & cụm cố định (10 câu)', '2 bộ bài đọc ngắn luyện giới từ, collocation, dạng từ và cấu trúc lịch sự.', 'READING', 'PART_PRACTICE', 'B1', 10, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (205, 205, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (205, 205, 1, 'Reading Part 1 — Bộ 1 & Bộ 2', 'Đọc cả câu trước khi chọn từ điền chỗ trống.', 10, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 243, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 244, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 245, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 246, 1, 4);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 247, 1, 5);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 248, 1, 6);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 249, 1, 7);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 250, 1, 8);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 251, 1, 9);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (205, 252, 1, 10);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (206, 'RD-PART2-01', 'Reading Part 2: Sắp xếp câu liên kết (4 chủ đề)', '4 bài sắp xếp 5 câu A–E sau câu mở đầu (Pancakes, Marie Curie, Sleep, Venice). Hỗ trợ nút Lên/Xuống.', 'READING', 'PART_PRACTICE', 'B1', 12, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (206, 206, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (206, 206, 2, 'Reading Part 2 — Sắp xếp câu (4 bài)', 'Dùng nút Lên/Xuống để sắp xếp đúng mạch liên kết.', 12, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (206, 253, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (206, 254, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (206, 255, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (206, 256, 1, 4);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (207, 'RD-PART3-01', 'Reading Part 3: Ghép ý kiến 4 người (Working from Home & Fast Food)', '2 bộ đọc hiểu ý kiến 4 nhân vật với 14 nhận định, luyện kỹ năng bắt từ chỉ thái độ.', 'READING', 'PART_PRACTICE', 'B1', 15, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (207, 207, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (207, 207, 3, 'Reading Part 3 — Ghép ý kiến', 'Đọc quan điểm của A–D và ghép chính xác từng câu hỏi.', 15, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (207, 257, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (207, 258, 1, 2);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (208, 'RD-PART4-01', 'Reading Part 4: Ghép tiêu đề 7 đoạn văn (Sleep & Coffee)', '2 bài đọc dài 7 đoạn – 8 tiêu đề (thừa 1 tiêu đề nhiễu), luyện đọc ý chính và loại trừ.', 'READING', 'PART_PRACTICE', 'B2', 20, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (208, 208, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (208, 208, 4, 'Reading Part 4 — Ghép tiêu đề 7/8', 'Đọc tiêu đề trước, đối chiếu ý chính từng đoạn, loại 1 tiêu đề thừa.', 20, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (208, 259, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (208, 260, 1, 2);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (209, 'LS-PART1-01', 'Listening Part 1: 5 nhóm thông tin cụ thể & Bẫy đổi ý (10 câu)', 'Luyện bắt số điện thoại, mã đặt chỗ, giờ, giá tiền, chỉ đường và thông báo sân bay/lịch trình.', 'LISTENING', 'PART_PRACTICE', 'B1', 15, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (209, 209, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (209, 209, 1, 'Listening Part 1 — 10 tình huống ngắn', 'Chế độ thi giới hạn 2 lượt nghe và ẩn script đến khi nộp bài.', 15, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 261, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 262, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 263, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 264, 1, 4);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 265, 1, 5);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 266, 1, 6);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 267, 1, 7);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 268, 1, 8);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 269, 1, 9);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (209, 270, 1, 10);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (210, 'LS-PART23-01', 'Listening Part 2 & 3: Ghép 4 người nói & Hội thoại Man/Woman/Both', '2 bộ Part 2 (Hobbies, Shopping) và 2 hội thoại Part 3 (Weekend Plans, Studying).', 'LISTENING', 'PART_PRACTICE', 'B2', 18, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (210, 210, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (210, 210, 2, 'Listening Part 2 — 4 người nói', 'Ghép 4 người nói với 6 lựa chọn (thừa 2).', 18, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (210, 271, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (210, 272, 1, 2);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (211, 210, 3, 'Listening Part 3 — Hội thoại Man/Woman/Both', 'Xác định ý kiến thuộc về Man, Woman hay Both.', 18, TRUE, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (211, 273, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (211, 274, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (211, 275, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (211, 276, 1, 4);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (211, 277, 1, 5);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (211, 278, 1, 6);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (211, 279, 1, 7);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (211, 280, 1, 8);
INSERT INTO exams (id, code, title, description, skill, exam_kind, estimated_level, duration_minutes, verified_format, format_label, status) VALUES (211, 'LS-PART4-01', 'Listening Part 4: Bài nói dài — Thái độ & Khuyến nghị (8 câu)', '4 bài nói độc thoại (Tour Guide, Manager, Lecture, Local News), luyện nghe ý định và thái độ.', 'LISTENING', 'PART_PRACTICE', 'B2', 15, FALSE, 'Đề luyện theo chuyên đề (từ tài liệu ôn)', 'PUBLISHED');
INSERT INTO exam_versions (id, exam_id, version_number, config_json, published) VALUES (211, 211, 1, '{"allowBackNavigation":true,"showTimer":true,"maxAudioPlaysExam":2,"hideTranscriptInExam":true}', TRUE);
INSERT INTO exam_sections (id, exam_version_id, part_number, title, instructions_vi, duration_minutes, allow_back_navigation, sort_order) VALUES (212, 211, 4, 'Listening Part 4 — 4 bài nói dài', 'Nghe mục đích, thái độ và khuyến nghị của người nói.', 15, TRUE, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (212, 281, 1, 1);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (212, 282, 1, 2);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (212, 283, 1, 3);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (212, 284, 1, 4);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (212, 285, 1, 5);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (212, 286, 1, 6);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (212, 287, 1, 7);
INSERT INTO exam_section_questions (section_id, question_id, question_revision, sort_order) VALUES (212, 288, 1, 8);

-- Reset identity sequences safely above seeded IDs (PostgreSQL & H2 compatible)
ALTER TABLE topics ALTER COLUMN id RESTART WITH 5000;
ALTER TABLE lessons ALTER COLUMN id RESTART WITH 5000;
ALTER TABLE templates ALTER COLUMN id RESTART WITH 5000;
ALTER TABLE vocabulary_entries ALTER COLUMN id RESTART WITH 5000;
ALTER TABLE question_groups ALTER COLUMN id RESTART WITH 5000;
ALTER TABLE questions ALTER COLUMN id RESTART WITH 5000;
ALTER TABLE exams ALTER COLUMN id RESTART WITH 5000;
ALTER TABLE exam_versions ALTER COLUMN id RESTART WITH 5000;
ALTER TABLE exam_sections ALTER COLUMN id RESTART WITH 5000;
