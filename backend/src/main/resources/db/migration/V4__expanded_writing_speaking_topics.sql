-- =============================================================================
-- V4: Expanded Aptis ESOL General Writing & Speaking Topic Bank
-- Curated from docs/materials/05_luyen_bo_sung_speaking.md & 06_luyen_bo_sung_writing.md
-- Adds 18 new Writing tasks (IDs 310..327) and 18 new Speaking tasks (IDs 328..345)
-- covering all 4 Parts and 12 core Aptis topics.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. WRITING PART 1 (Short messages, 1–5 words each, ~3 minutes)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    310, NULL, 'WRITING', 1, 'WRITING',
    'Writing Part 1 — Trang mua sắm online (3 phút, trả lời 1–5 từ mỗi câu):
1. What is your first name?
2. Which city do you live in?
3. What is your favourite thing to buy online?
4. How do you usually pay?
5. Which day of the week is best for delivery?',
    'B1', 'shopping', 5, 25, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    311, NULL, 'WRITING', 1, 'WRITING',
    'Writing Part 1 — Công ty du lịch (3 phút, trả lời 1–5 từ mỗi câu):
1. Where do you want to travel next?
2. When would you like to go?
3. Who are you travelling with?
4. How many days will you stay?
5. What kind of hotel do you prefer?',
    'B1', 'travel', 5, 25, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    312, NULL, 'WRITING', 1, 'WRITING',
    'Writing Part 1 — Khóa học tiếng Anh online (3 phút, trả lời 1–5 từ mỗi câu):
1. What is your job or major?
2. What is your current English level?
3. Why are you learning English?
4. How many hours a week can you study?
5. When would you like to start?',
    'B1', 'education', 5, 25, 'PUBLISHED'
);

-- -----------------------------------------------------------------------------
-- 2. WRITING PART 2 (Short form response, 20–30 words, ~7 minutes)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    313, NULL, 'WRITING', 2, 'WRITING',
    'Writing Part 2 — Câu lạc bộ chạy bộ (7 phút, 20–30 từ):
You are joining a local running club. Please fill in the form: Tell us how often you run and why you want to join the club.',
    'B1', 'health', 20, 35, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    314, NULL, 'WRITING', 2, 'WRITING',
    'Writing Part 2 — Vườn rau cộng đồng (7 phút, 20–30 từ):
You want to become a member of a community vegetable garden. Please write about your interest in gardening and how you can help.',
    'B1', 'environment', 20, 35, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    315, NULL, 'WRITING', 2, 'WRITING',
    'Writing Part 2 — Câu lạc bộ công thức nấu ăn (7 phút, 20–30 từ):
You are joining an online cooking and recipe club. Please tell other members about your favourite dish and when you usually cook it.',
    'B1', 'food', 20, 35, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    316, NULL, 'WRITING', 2, 'WRITING',
    'Writing Part 2 — Nhóm trao đổi ngôn ngữ (7 phút, 20–30 từ):
You are registering for a language exchange group. Write about the languages you speak, what you want to practise, and what you can offer.',
    'B1', 'education', 20, 35, 'PUBLISHED'
);

-- -----------------------------------------------------------------------------
-- 3. WRITING PART 3 (3 chat responses, 30–40 words each, ~10 minutes)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    317, NULL, 'WRITING', 3, 'WRITING',
    'Writing Part 3 — Diễn đàn Food & Cooking (10 phút, 30–40 từ mỗi câu):
Q1 (Linh): What is a traditional dish from your country and when do people eat it?
Q2 (Nam): Do you think it is better to eat at home or in restaurants? Why?
Q3 (Mai): How can busy students and workers eat more healthily?',
    'B1', 'food', 90, 130, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    318, NULL, 'WRITING', 3, 'WRITING',
    'Writing Part 3 — Diễn đàn Shopping & Money (10 phút, 30–40 từ mỗi câu):
Q1 (Alex): Where do you usually buy your clothes?
Q2 (Sara): Do you prefer shopping online or in physical shops? Why?
Q3 (Ben): What was the best bargain you have ever found?',
    'B1', 'shopping', 90, 130, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    319, NULL, 'WRITING', 3, 'WRITING',
    'Writing Part 3 — Diễn đàn Health & Lifestyle (10 phút, 30–40 từ mỗi câu):
Q1 (Huy): How do you usually relax when you feel stressed?
Q2 (Trang): Do you think gyms should be free for everyone?
Q3 (Long): Why do many young people skip breakfast?',
    'B2', 'health', 90, 130, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    320, NULL, 'WRITING', 3, 'WRITING',
    'Writing Part 3 — Diễn đàn Travel & Holidays (10 phút, 30–40 từ mỗi câu):
Q1 (Vy): Where did you go on your last memorable trip?
Q2 (Duc): Is it better to travel alone or in a group?
Q3 (An): What three things do you always pack when you travel?',
    'B1', 'travel', 90, 130, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    321, NULL, 'WRITING', 3, 'WRITING',
    'Writing Part 3 — Diễn đàn Housing & City Life (10 phút, 30–40 từ mỗi câu):
Q1 (Hoa): Can you describe the place where you currently live?
Q2 (Tuan): What would your dream home look like?
Q3 (Chi): Is it better for students to live with their parents or independently?',
    'B2', 'housing', 90, 130, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    322, NULL, 'WRITING', 3, 'WRITING',
    'Writing Part 3 — Diễn đàn Work & Career (10 phút, 30–40 từ mỗi câu):
Q1 (Minh): Do you prefer working in a team or working alone? Why?
Q2 (Ngoc): What skills do you think are most important for your future job?
Q3 (Khanh): Should employees be allowed to choose their own working hours?',
    'B2', 'work', 90, 130, 'PUBLISHED'
);

-- -----------------------------------------------------------------------------
-- 4. WRITING PART 4 (Dual Emails: Informal 40–50w + Formal 120–150w, ~30 minutes)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    323, NULL, 'WRITING', 4, 'WRITING',
    'Writing Part 4 — Công ty hủy buổi dã ngoại mùa hè (30 phút):
Thông báo: Công ty quyết định hủy buổi dã ngoại mùa hè hằng năm (annual summer picnic) để tiết kiệm chi phí.
1. Email thân mật (40–50 từ) gửi đồng nghiệp thân: bày tỏ cảm xúc và đề nghị tự tổ chức một buổi gặp mặt nhỏ.
2. Email trang trọng (120–150 từ) gửi Giám đốc nhân sự (Mr Harris): nêu lý do dã ngoại quan trọng cho tinh thần nhóm, đề xuất phương án tiết kiệm hơn và đề nghị cân nhắc lại.',
    'B2', 'work', 160, 220, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    324, NULL, 'WRITING', 4, 'WRITING',
    'Writing Part 4 — Quán cà phê ngừng cung cấp Wi-Fi miễn phí (30 phút):
Thông báo: Quán cà phê quen thuộc nơi bạn hay học bài sẽ ngừng cung cấp Wi-Fi miễn phí từ tuần sau.
1. Email thân mật (40–50 từ) gửi bạn học: báo tin, bày tỏ sự bất tiện và rủ tìm địa điểm học mới.
2. Email trang trọng (120–150 từ) gửi Quản lý quán (Dear Manager): nêu rõ bạn là khách hàng quen, tác động đến sinh viên/freelancer, đề xuất giải pháp dung hòa (ví dụ miễn phí Wi-Fi cho khách gọi đồ uống) và hỏi ngày áp dụng chính thức.',
    'B2', 'technology', 160, 220, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    325, NULL, 'WRITING', 4, 'WRITING',
    'Writing Part 4 — Siêu thị ngừng phát túi nhựa miễn phí (30 phút):
Thông báo: Chuỗi siêu thị gần nhà bạn sẽ ngừng phát túi nhựa miễn phí từ tháng sau và tính phí cho mọi loại túi.
1. Email thân mật (40–50 từ) gửi bạn bè: chia sẻ suy nghĩ của bạn về thay đổi này và nhắc nhau mang túi vải.
2. Email trang trọng (120–150 từ) gửi Ban quản lý siêu thị (Dear Sir or Madam): bày tỏ quan điểm (ủng hộ bảo vệ môi trường hoặc lo ngại bất tiện ban đầu), đề xuất tặng/giảm giá túi tái sử dụng trong tháng đầu và kiến nghị đặt biển nhắc rõ ràng.',
    'B2', 'environment', 160, 220, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    326, NULL, 'WRITING', 4, 'WRITING',
    'Writing Part 4 — Trung tâm cộng đồng hủy lớp tiếng Anh buổi tối (30 phút):
Thông báo: Trung tâm cộng đồng thông báo hủy toàn bộ các lớp tiếng Anh buổi tối từ học kỳ tới do thiếu phòng học.
1. Email thân mật (40–50 từ) gửi bạn cùng lớp: bày tỏ sự thất vọng và hỏi xem có nên chuyển sang học nhóm online không.
2. Email trang trọng (120–150 từ) gửi Giám đốc trung tâm: nêu rõ lợi ích của lớp buổi tối với sinh viên và người đi làm, đề xuất chuyển một phần sang lớp cuối tuần hoặc kết hợp học trực tuyến để duy trì khóa học.',
    'B2', 'society', 160, 220, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, word_limit_min, word_limit_max, status) VALUES (
    327, NULL, 'WRITING', 4, 'WRITING',
    'Writing Part 4 — Trường đại học yêu cầu nộp bài luận bản in (30 phút):
Thông báo: Khoa thông báo từ kỳ này sinh viên năm cuối phải nộp bài luận bằng bản in giấy thay vì nộp file online.
1. Email thân mật (40–50 từ) gửi bạn cùng khóa: phàn nàn về chi phí in ấn/thời gian đi lại và hẹn đi in chung nếu bắt buộc.
2. Email trang trọng (120–150 từ) gửi Trưởng khoa (Dear Sir or Madam): bày tỏ lo ngại về chi phí cho sinh viên và lãng phí giấy, đề xuất tiếp tục nhận bản mềm qua hệ thống trường hoặc chỉ in bản tóm tắt.',
    'B2', 'education', 160, 220, 'PUBLISHED'
);

-- -----------------------------------------------------------------------------
-- 5. SPEAKING PART 1 (3 personal questions, 30 seconds each)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    328, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Birthdays & Celebrations (30 giây/câu):
Q1: How do you usually celebrate your birthday?
Q2: What is your favourite holiday of the year?
Q3: Do you prefer big parties or small family gatherings?
(Gợi ý từ vựng: gather, throw a party, relatives, traditional, meaningful)',
    'B1', 'family', 10, 30, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    329, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Reading & Books (30 giây/câu):
Q1: Do you enjoy reading in your free time?
Q2: What was the last book or article you read?
Q3: Do you prefer paper books or e-books? Why?
(Gợi ý từ vựng: novel, plot, borrow, bedtime, convenient)',
    'B1', 'hobbies', 10, 30, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    330, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Cooking & Meals (30 giây/câu):
Q1: Who usually cooks in your family?
Q2: What was the first dish you learned to cook?
Q3: Do you think cooking is difficult or enjoyable for you?
(Gợi ý từ vựng: recipe, fresh ingredients, from scratch, healthy, delicious)',
    'B1', 'food', 10, 30, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    331, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Sleep & Staying Healthy (30 giây/câu):
Q1: How many hours do you usually sleep every night?
Q2: Do you ever have trouble sleeping before an exam?
Q3: What do you do to stay healthy?
(Gợi ý từ vựng: balanced diet, regular exercise, stay up late, stressed, routine)',
    'B1', 'health', 10, 30, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    332, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Money & Budgeting (30 giây/câu):
Q1: Do you try to save money each month?
Q2: What do you spend most of your money on?
Q3: Do you think young people spend too much money nowadays?
(Gợi ý từ vựng: budget, afford, bargain, living expenses, save up)',
    'B1', 'shopping', 10, 30, 'PUBLISHED'
);

-- -----------------------------------------------------------------------------
-- 6. SPEAKING PART 2 (Describe a picture + 2 follow-up questions, 45 seconds each)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    333, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Phòng khám bác sĩ (45 giây/câu):
[Bối cảnh ảnh: Một bác sĩ mặc áo blouse trắng đang đo huyết áp cho bệnh nhân trong phòng khám; trên bàn có máy tính và hồ sơ bệnh án; bác sĩ mỉm cười trấn an.]
Q1: Describe this picture in detail.
Q2: Tell me about the last time you visited a doctor or clinic.
Q3: Do you think people today look after their health enough?',
    'B1', 'health', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    334, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Sân bay đông đúc (45 giây/câu):
[Bối cảnh ảnh: Sảnh khởi hành sân bay nhộn nhịp; một cặp đôi kéo vali hướng tới quầy check-in, một người đàn ông đang xem bảng giờ bay; phía sau có nhiều hành khách và cửa hàng.]
Q1: Describe what you can see in this picture.
Q2: Describe a journey you remember well.
Q3: Do you think travelling by plane is better than travelling by train?',
    'B1', 'travel', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    335, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Kẹt xe giờ cao điểm (45 giây/câu):
[Bối cảnh ảnh: Một con đường lớn trong thành phố đang kẹt xe nghiêm trọng với hàng trăm ô tô, xe buýt và xe máy nối đuôi nhau; phía sau là các tòa nhà cao tầng và cầu vượt.]
Q1: Describe this picture.
Q2: How do you usually deal with heavy traffic in your city?
Q3: What can be done to reduce traffic jams in big cities?',
    'B2', 'housing', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    336, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Tình nguyện dọn bãi biển (45 giây/câu):
[Bối cảnh ảnh: Một nhóm tình nguyện viên trẻ đeo găng tay đang nhặt chai nhựa và túi rác dọc bãi biển; một bạn nam cầm túi rác lớn, mọi người trông mệt nhưng rất tự hào.]
Q1: Describe this picture.
Q2: Have you ever taken part in any volunteer or community activity?
Q3: Why do some people choose not to volunteer?',
    'B2', 'environment', 10, 45, 'PUBLISHED'
);

-- -----------------------------------------------------------------------------
-- 7. SPEAKING PART 3 (Compare 2 pictures + 2 follow-up questions, 45 seconds each)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    337, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Học online vs Học trên lớp (45 giây/câu):
[Ảnh 1: Một sinh viên ngồi học một mình ở nhà với laptop và tai nghe. Ảnh 2: Giáo viên đang giảng bài trước một lớp học đông sinh viên thảo luận sôi nổi.]
Q1: Compare these two learning environments.
Q2: What kind of people would prefer each way of studying?
Q3: Which method do you think is more effective for learning English?',
    'B2', 'education', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    338, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Khách sạn vs Cắm trại (45 giây/câu):
[Ảnh 1: Phòng khách sạn hiện đại, tiện nghi với giường lớn hướng biển. Ảnh 2: Chiếc lều nhỏ dựng giữa khu rừng xanh mát bên cạnh bếp lửa trại.]
Q1: Compare these two places to stay on holiday.
Q2: What are the main advantages of each type of accommodation?
Q3: Where would you prefer to spend your next holiday and why?',
    'B1', 'travel', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    339, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Ăn đường phố vs Nhà hàng (45 giây/câu):
[Ảnh 1: Một người mua đồ ăn nhanh tại quầy ẩm thực đường phố nhộn nhịp. Ảnh 2: Một cặp đôi dùng bữa tối trong nhà hàng sang trọng, yên tĩnh.]
Q1: Compare these two eating experiences.
Q2: What kind of people or occasions suit each place?
Q3: Which option offers better value for money in your opinion?',
    'B1', 'food', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    340, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Làm việc một mình vs Họp nhóm (45 giây/câu):
[Ảnh 1: Một nhân viên tập trung làm việc trước máy tính trong phòng yên tĩnh. Ảnh 2: Một nhóm 5 người đang trao đổi ý tưởng sôi nổi quanh bàn họp.]
Q1: Compare these two ways of working.
Q2: What are the benefits of working alone versus working in a team?
Q3: Which way of working do you prefer and why?',
    'B2', 'work', 10, 45, 'PUBLISHED'
);

-- -----------------------------------------------------------------------------
-- 8. SPEAKING PART 4 (1-minute preparation + 2-minute talk covering 3 questions)
-- -----------------------------------------------------------------------------
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    341, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Communication & Technology (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: How do you usually stay in touch with friends or relatives who live far away?
Q2: Do you think handwritten letters and phone calls are becoming old-fashioned?
Q3: Will translation apps ever completely replace learning foreign languages?',
    'B2', 'technology', 60, 120, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    342, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Role Models & Influence (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Who is a person you admire most, and how have they influenced you?
Q2: Do you think celebrities have too much influence on young people today?
Q3: What qualities make someone a good role model in society?',
    'B2', 'society', 60, 120, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    343, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Challenges & Taking Risks (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Tell me about a time you did something really challenging and how you felt.
Q2: Why do some people prefer to avoid challenges and stay in their comfort zone?
Q3: How important is it to take reasonable risks in life or career?',
    'B2', 'work', 60, 120, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    344, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Education & Lifelong Learning (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Tell me about a teacher who had a positive impact on you.
Q2: Do you think university education should be free for everyone?
Q3: Is online education as effective as traditional classroom learning?',
    'B2', 'education', 60, 120, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    345, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: City vs Countryside Life (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Would you prefer to live in a big city or in the countryside? Why?
Q2: What are the biggest problems facing people who live in major cities today?
Q3: How can life in rural areas be improved to attract more young people?',
    'B2', 'housing', 60, 120, 'PUBLISHED'
);

ALTER TABLE questions ALTER COLUMN id RESTART WITH 400;
