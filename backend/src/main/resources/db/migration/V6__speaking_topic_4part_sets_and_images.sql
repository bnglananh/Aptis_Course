-- =============================================================================
-- V6: Complete 6 Speaking Topic Sets (each Topic has ALL 4 Parts: P1 -> P2 -> P3 -> P4)
-- + Real local exam photographs in payload_json for all Part 2 (1 photo) & Part 3 (2 photos).
-- Topics: travel, education, health, food, work, housing
-- =============================================================================

-- 1. Attach local exam photographs to existing Part 2 & Part 3 Speaking questions
UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/travel-p2.jpg","caption":"Ảnh Part 2 — Sảnh làm thủ tục tại sân bay"}]}'
WHERE id = 334;

UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/travel-p3-a.jpg","caption":"Ảnh A — Phòng khách sạn hướng biển"},{"url":"/speaking-images/travel-p3-b.jpg","caption":"Ảnh B — Cắm trại ngoài trời gần thiên nhiên"}]}'
WHERE id = 338;

UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/education-p3-a.jpg","caption":"Ảnh A — Học trực tuyến một mình tại nhà"},{"url":"/speaking-images/education-p3-b.jpg","caption":"Ảnh B — Học trực tiếp cùng giáo viên trên lớp"}]}'
WHERE id = 337;

UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/health-p2.jpg","caption":"Ảnh Part 2 — Bác sĩ khám sức khỏe tại phòng khám"}]}'
WHERE id = 333;

UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/food-p3-a.jpg","caption":"Ảnh A — Quầy ẩm thực đường phố nhộn nhịp"},{"url":"/speaking-images/food-p3-b.jpg","caption":"Ảnh B — Bữa tối tại nhà hàng sang trọng"}]}'
WHERE id = 339;

UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/work-p3-a.jpg","caption":"Ảnh A — Làm việc độc lập tại bàn làm việc"},{"url":"/speaking-images/work-p3-b.jpg","caption":"Ảnh B — Họp nhóm thảo luận quanh bàn"}]}'
WHERE id = 340;

UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/housing-p2.jpg","caption":"Ảnh Part 2 — Kẹt xe giờ cao điểm trong thành phố"}]}'
WHERE id = 335;

-- 2. Complete missing Parts so EVERY one of the 6 core topics has Part 1, 2, 3, and 4

-- TRAVEL Part 1 (id=350)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    350, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Travel & Holidays (30 giây/câu):
Q1: How do you usually travel to university or work?
Q2: What is a place in Vietnam you would love to visit?
Q3: Do you prefer travelling by train, bus, or motorbike? Why?
(Từ gợi ý: public transport, scenery, convenient, affordable, explore)',
    'B1', 'travel', 10, 30, 'PUBLISHED'
);

-- EDUCATION Part 1 (id=351) & Part 2 with photo (id=352)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    351, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — School Days & Learning (30 giây/câu):
Q1: What was your favourite subject at school?
Q2: Where do you usually study when preparing for an exam?
Q3: How is studying today different from ten years ago?
(Từ gợi ý: classmate, deadline, online resources, quiet library, concentrate)',
    'B1', 'education', 10, 30, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    352, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Học nhóm trong thư viện (45 giây/câu):
Q1: Describe what you can see in this picture.
Q2: Tell me about a time you studied with friends for an important test.
Q3: Do you think studying in a group is better than studying alone?',
    '{"images":[{"url":"/speaking-images/education-p2.jpg","caption":"Ảnh Part 2 — Sinh viên học nhóm tại thư viện"}]}',
    'B1', 'education', 10, 45, 'PUBLISHED'
);

-- HEALTH Part 3 with 2 photos (id=353) & Part 4 (id=354)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    353, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Tập gym trong nhà vs Chạy bộ công viên (45 giây/câu):
Q1: Compare these two ways of exercising.
Q2: What kind of people would prefer each activity?
Q3: Which way of keeping fit is better in your opinion and why?',
    '{"images":[{"url":"/speaking-images/health-p3-a.jpg","caption":"Ảnh A — Tập luyện tại phòng gym hiện đại"},{"url":"/speaking-images/health-p3-b.jpg","caption":"Ảnh B — Chạy bộ buổi sáng ngoài công viên"}]}',
    'B1', 'health', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    354, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Healthy Living & Stress (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Tell me about a healthy habit you have tried to build recently.
Q2: Why do many students and young workers find it hard to stay healthy?
Q3: Should governments do more to encourage people to exercise and eat well?',
    'B2', 'health', 60, 120, 'PUBLISHED'
);

-- FOOD Part 2 with photo (id=355) & Part 4 (id=356)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    355, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Lớp học nấu ăn (45 giây/câu):
Q1: Describe this picture in detail.
Q2: Have you ever taken a class or watched a video to learn a new skill?
Q3: Do you think schools should teach basic cooking skills to students?',
    '{"images":[{"url":"/speaking-images/food-p2.jpg","caption":"Ảnh Part 2 — Lớp thực hành nấu ăn"}]}',
    'B1', 'food', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    356, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Eating Habits & Traditional Food (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Tell me about a memorable meal you shared with family or friends.
Q2: Why is fast food becoming more popular among young people?
Q3: How important is it to preserve traditional dishes in modern society?',
    'B2', 'food', 60, 120, 'PUBLISHED'
);

-- WORK Part 1 (id=357) & Part 2 with photo (id=358)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    357, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Work, Career & Routine (30 giây/câu):
Q1: What kind of job would you like to do in the future?
Q2: Are you more productive in the morning or in the evening?
Q3: What is the most important quality of a good colleague?
(Từ gợi ý: punctual, supportive, teamwork, career path, work-life balance)',
    'B1', 'work', 10, 30, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    358, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Thuyết trình công việc (45 giây/câu):
Q1: Describe what is happening in this picture.
Q2: Tell me about a presentation or speech you gave at university or work.
Q3: Why do many people feel nervous when speaking in front of a group?',
    '{"images":[{"url":"/speaking-images/work-p2.jpg","caption":"Ảnh Part 2 — Diễn giả thuyết trình trong hội thảo"}]}',
    'B2', 'work', 10, 45, 'PUBLISHED'
);

-- HOUSING Part 1 (id=359) & Part 3 with 2 photos (id=360)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    359, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Home & Neighbourhood (30 giây/câu):
Q1: Can you describe the area where you live now?
Q2: Do you know your neighbours well?
Q3: What would you like to improve about your neighbourhood?
(Từ gợi ý: peaceful, convenient, green space, friendly, public facilities)',
    'B1', 'housing', 10, 30, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    360, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Nhà gỗ sân vườn vs Căn hộ kính hiện đại (45 giây/câu):
Q1: Compare these two types of homes.
Q2: What kind of people would choose to live in each home?
Q3: Which type of home is better for a young family in your opinion?',
    '{"images":[{"url":"/speaking-images/housing-p3-a.jpg","caption":"Ảnh A — Nhà gỗ truyền thống có sân vườn"},{"url":"/speaking-images/housing-p3-b.jpg","caption":"Ảnh B — Căn hộ kính hiện đại trong thành phố"}]}',
    'B2', 'housing', 10, 45, 'PUBLISHED'
);

ALTER TABLE questions ALTER COLUMN id RESTART WITH 450;
