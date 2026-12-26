-- =============================================================================
-- V12: Complete ALL 12 Aptis Speaking Topics x 4 Parts + 100% Real Photos
--   1. Attach local real photos to the 4 legacy no-image Part 2/3 prompts (297, 298, 299, 336).
--   2. Normalize stray 'society' Speaking topic into 'community' (clean 12-topic taxonomy).
--   3. Add 16 new Speaking tasks (IDs 601..616) so ALL 12/12 topics have P1, P2, P3, and P4,
--      with 100% of Part 2 (1 photo) & Part 3 (2 contrasting photos) visually illustrated.
-- =============================================================================

-- 1. Attach photos to legacy Part 2 & Part 3 Speaking questions
UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/health-p2.jpg","caption":"Ảnh Part 2 — Bác sĩ kiểm tra sức khỏe tại phòng khám"}]}'
WHERE id = 297;

UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/environment-p2.jpg","caption":"Ảnh Part 2 — Tình nguyện viên thu gom rác nhựa trên bãi biển"}]}'
WHERE id IN (298, 336);

UPDATE questions
SET payload_json = '{"images":[{"url":"/speaking-images/education-p3-a.jpg","caption":"Ảnh A — Sinh viên học trực tuyến một mình tại nhà"},{"url":"/speaking-images/education-p3-b.jpg","caption":"Ảnh B — Học trực tiếp cùng giáo viên trên lớp"}]}'
WHERE id = 299;

-- 2. Normalize stray 'society' topic into 'community'
UPDATE questions SET topic = 'community' WHERE skill = 'SPEAKING' AND topic = 'society';

-- 3. Complete remaining 6 topics: environment, hobbies, technology, community, family, shopping

-- ENVIRONMENT: Part 1 (601), Part 3 (602), Part 4 (603)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    601, NULL, 'SPEAKING', 1, 'SPEAKING',
    'Speaking Part 1 — Environment & Daily Habits (30 giây/câu):
Q1: What is the weather usually like in your hometown?
Q2: Do you do anything at home to recycle or save energy?
Q3: Is there a park or green space near where you live?
(Từ gợi ý: recycle, plastic bags, public park, fresh air, save electricity)',
    'B1', 'environment', 10, 30, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    602, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Đạp xe đi làm vs Kẹt xe ô tô (45 giây/câu):
Q1: Compare these two ways of travelling in a city.
Q2: What are the benefits and drawbacks of cycling compared to driving?
Q3: How can cities encourage more people to use green transport?',
    '{"images":[{"url":"/speaking-images/environment-p3-a.jpg","caption":"Ảnh A — Người dân đạp xe trên làn đường xanh"},{"url":"/speaking-images/housing-p2.jpg","caption":"Ảnh B — Dòng xe cộ kẹt cứng giờ cao điểm"}]}',
    'B2', 'environment', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    603, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Protecting the Environment (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Tell me about an environmental problem in your area that worries you.
Q2: How does this problem affect local residents in daily life?
Q3: Do you think individuals or governments have a bigger responsibility to solve climate issues?',
    'B2', 'environment', 60, 120, 'PUBLISHED'
);

-- HOBBIES: Part 2 (604), Part 3 (605), Part 4 (606)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    604, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Chơi board game cùng bạn bè (45 giây/câu):
Q1: Describe what you can see in this picture.
Q2: What indoor games or hobbies do you enjoy doing with friends?
Q3: Why is it important for students to make time for hobbies?',
    '{"images":[{"url":"/speaking-images/hobbies-p2.jpg","caption":"Ảnh Part 2 — Nhóm bạn chơi trò chơi bàn cờ cùng nhau"}]}',
    'B1', 'hobbies', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    605, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Đọc sách yên tĩnh vs Lễ hội âm nhạc ngoài trời (45 giây/câu):
Q1: Compare these two ways of spending free time.
Q2: What kind of people would enjoy each activity more?
Q3: Which activity would you choose on a weekend evening and why?',
    '{"images":[{"url":"/speaking-images/hobbies-p3-a.jpg","caption":"Ảnh A — Đọc sách thư giãn trong không gian yên tĩnh"},{"url":"/speaking-images/hobbies-p3-b.jpg","caption":"Ảnh B — Không khí sôi động tại buổi hòa nhạc ngoài trời"}]}',
    'B1', 'hobbies', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    606, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Leisure Time & Personal Growth (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Tell me about a hobby or skill you would like to learn in the future.
Q2: How has the way young people spend their free time changed in recent years?
Q3: Do you think turning a hobby into a full-time job is a good idea?',
    'B2', 'hobbies', 60, 120, 'PUBLISHED'
);

-- TECHNOLOGY: Part 2 (607), Part 3 (608)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    607, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Sử dụng laptop cùng nhau (45 giây/câu):
Q1: Describe what is happening in this picture.
Q2: How many hours a day do you spend using digital devices?
Q3: Do you think young people depend too much on laptops and smartphones?',
    '{"images":[{"url":"/speaking-images/technology-p2.jpg","caption":"Ảnh Part 2 — Nhóm bạn trẻ cùng làm việc trên máy tính xách tay"}]}',
    'B1', 'technology', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    608, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Đọc báo giấy truyền thống vs Đọc tin trên thiết bị số (45 giây/câu):
Q1: Compare these two ways of reading news and getting information.
Q2: Why do some people still prefer printed books and newspapers?
Q3: Will digital screens completely replace printed media in the future?',
    '{"images":[{"url":"/speaking-images/technology-p3-a.jpg","caption":"Ảnh A — Đọc báo giấy và tài liệu in truyền thống"},{"url":"/speaking-images/technology-p3-b.jpg","caption":"Ảnh B — Đọc tin tức và làm việc trên thiết bị số"}]}',
    'B2', 'technology', 10, 45, 'PUBLISHED'
);

-- COMMUNITY: Part 2 (609), Part 3 (610)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    609, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Vườn rau cộng đồng (45 giây/câu):
Q1: Describe what you can see in this picture.
Q2: Are there any community projects or local clubs in your neighbourhood?
Q3: How do shared community spaces help bring neighbours closer together?',
    '{"images":[{"url":"/speaking-images/community-p2.jpg","caption":"Ảnh Part 2 — Người dân cùng chăm sóc vườn cây cộng đồng"}]}',
    'B1', 'community', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    610, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Lễ hội cộng đồng nhộn nhịp vs Công viên yên bình (45 giây/câu):
Q1: Compare these two public places in a town or city.
Q2: Why are both lively social events and quiet parks important for a community?
Q3: Which place would you rather visit on a Sunday afternoon and why?',
    '{"images":[{"url":"/speaking-images/community-p3-a.jpg","caption":"Ảnh A — Sự kiện ngoài trời đông vui của cộng đồng"},{"url":"/speaking-images/community-p3-b.jpg","caption":"Ảnh B — Công viên xanh yên bình với ghế đá và cây cối"}]}',
    'B2', 'community', 10, 45, 'PUBLISHED'
);

-- FAMILY: Part 2 (611), Part 3 (612), Part 4 (613)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    611, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Bữa cơm quây quần gia đình (45 giây/câu):
Q1: Describe what you can see in this picture.
Q2: How often does your family eat meals together?
Q3: Why are family gatherings important in Vietnamese culture?',
    '{"images":[{"url":"/speaking-images/family-p2.jpg","caption":"Ảnh Part 2 — Gia đình quây quần bên nhau trong bữa ăn"}]}',
    'B1', 'family', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    612, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Dã ngoại gia đình ngoài trời vs Gặp gỡ bạn bè tại quán cà phê (45 giây/câu):
Q1: Compare these two ways of spending time with loved ones.
Q2: What are the advantages of outdoor family picnics compared to meeting in a cafe?
Q3: Which kind of gathering do you enjoy more and why?',
    '{"images":[{"url":"/speaking-images/family-p3-a.jpg","caption":"Ảnh A — Dã ngoại thư giãn ngoài trời cùng gia đình"},{"url":"/speaking-images/family-p3-b.jpg","caption":"Ảnh B — Trò chuyện và nghe nhạc cùng bạn bè tại quán cà phê"}]}',
    'B1', 'family', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    613, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Family Relationships & Generation Gap (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Tell me about a memorable occasion you celebrated with your family.
Q2: Why do misunderstandings sometimes happen between parents and young adults?
Q3: How can family members stay close even when they live far apart?',
    'B2', 'family', 60, 120, 'PUBLISHED'
);

-- SHOPPING: Part 2 (614), Part 3 (615), Part 4 (616)
INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    614, NULL, 'SPEAKING', 2, 'SPEAKING',
    'Speaking Part 2 — Describe a Picture: Gian hàng rau củ quả tại chợ (45 giây/câu):
Q1: Describe what you can see in this picture.
Q2: Do you prefer buying fresh food at a local market or a supermarket?
Q3: What should shoppers check before buying food or clothes?',
    '{"images":[{"url":"/speaking-images/shopping-p2.jpg","caption":"Ảnh Part 2 — Gian hàng rau củ quả tươi tại chợ địa phương"}]}',
    'B1', 'shopping', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, payload_json, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    615, NULL, 'SPEAKING', 3, 'SPEAKING',
    'Speaking Part 3 — Compare Two Pictures: Mua sắm tại trung tâm thương mại vs Mua sắm trực tuyến tại nhà (45 giây/câu):
Q1: Compare these two ways of shopping.
Q2: What are the risks of online shopping compared to visiting a physical store?
Q3: Which way of shopping do you use more often and why?',
    '{"images":[{"url":"/speaking-images/shopping-p3-a.jpg","caption":"Ảnh A — Trung tâm thương mại hiện đại"},{"url":"/speaking-images/shopping-p3-b.jpg","caption":"Ảnh B — Mua sắm trực tuyến bằng laptop và điện thoại tại nhà"}]}',
    'B1', 'shopping', 10, 45, 'PUBLISHED'
);

INSERT INTO questions (id, group_id, skill, part_number, question_type, prompt, estimated_level, topic, prep_seconds, speak_seconds, status) VALUES (
    616, NULL, 'SPEAKING', 4, 'SPEAKING',
    'Speaking Part 4 — Abstract Topic: Consumer Habits & Spending Wisely (1 phút nháp, 2 phút nói trọn 3 câu):
Q1: Tell me about something useful you bought recently that you were very happy with.
Q2: Why do many people buy things they do not really need during big sales?
Q3: How can students manage their monthly budget more effectively?',
    'B2', 'shopping', 60, 120, 'PUBLISHED'
);

ALTER TABLE questions ALTER COLUMN id RESTART WITH 700;
