-- =============================================================================
-- V5: Ôn tập Ngữ pháp Aptis B1–B2 (Lý thuyết, Key nhận biết nhanh & 220 câu bài tập)
-- Source: docs/materials/19_on_tap_ngu_phap_aptis_b1_b2_220_cau.md
-- Adds 6 structured lessons (IDs 220..225) under skill GRAMMAR_VOCAB, part 1.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- LESSON 220: Lộ trình 7 ngày & Nhóm 1: Các thì (20 câu)
-- -----------------------------------------------------------------------------
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (
    220, 'GRAMMAR_VOCAB', 1, 'grammar',
    'Ôn tập Ngữ pháp B1–B2 — Lộ trình 7 ngày & Nhóm 1: Các thì (20 câu)',
    'B1', 'PUBLISHED',
    'Tổng quan lộ trình ôn 11 nhóm ngữ pháp trong 7 ngày và chuyên đề Nhóm 1 (Hiện tại đơn, Hiện tại tiếp diễn, Hiện tại hoàn thành, Quá khứ đơn, Tương lai will / be going to) kèm 20 câu thực hành.',
    '1. Xét nghĩa và mốc thời gian trước khi chọn thì: usually/every day -> HTĐ; now/at the moment -> HTTD; since + mốc / for + khoảng -> HTHT; yesterday/last/ago -> QKĐ.
2. Phân biệt I lived here for 3 years (đã kết thúc) với I have lived here for 3 years (kéo dài đến hiện tại).
3. Lộ trình 7 ngày: Ngày 1 (Nhóm 1) | Ngày 2 (Nhóm 2–3) | Ngày 3 (Nhóm 4–5) | Ngày 4 (Nhóm 6 + ôn câu sai) | Ngày 5 (Nhóm 7–8) | Ngày 6 (Nhóm 9–10) | Ngày 7 (Nhóm 11 + tổng hợp).',
    '- Dùng động từ trạng thái (like, know, believe) ở thì tiếp diễn (isn''t liking -> SAI, đúng là doesn''t like).
- Quên dùng HTTD cho lịch hẹn đã đặt bàn/sắp xếp (am having dinner) hoặc tình huống tạm thời (this week he is working).
- Dùng HTHT với mốc quá khứ xác định như in 2023, yesterday.',
    'Curated from Google Docs: Ôn tập ngữ pháp Aptis B1–B2 (220 câu)'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    220, 1, 'Lý thuyết cốt lõi — 5 nhóm thì trọng tâm (Phần A — Ưu tiên B1)',
    '• Hiện tại đơn (S + V(s/es)): thói quen, sự thật hiển nhiên, lịch trình cố định (tàu/xe).
• Hiện tại tiếp diễn (S + am/is/are + V-ing): hành động đang diễn ra, tình huống tạm thời (this week), hoặc kế hoạch đã sắp xếp/đặt chỗ.
• Hiện tại hoàn thành (S + have/has + V3): kinh nghiệm (ever, this is the first time), kết quả liên quan hiện tại (yet), hành động kéo dài đến nay (since/for).
• Quá khứ đơn (S + V2/ed): hành động đã kết thúc rõ mốc thời gian (yesterday, last weekend, in 2023).
• Tương lai: will + V (quyết định lúc nói, dự đoán chủ quan I think...); be going to + V (dự định đã có vé/kế hoạch hoặc dự đoán có căn cứ rõ ràng).',
    'Look at those dark clouds! It is going to rain. | "The phone is ringing." "I will answer it."'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    220, 2, 'Bài tập thực hành Nhóm 1 (20 câu trắc nghiệm 3 lựa chọn A/B/C)',
    '1. My sister usually ___ to work by bus. (A. goes | B. is going | C. has gone)
2. Please be quiet. The students ___ an exam. (A. take | B. are taking | C. took)
3. I ___ my best friend since we were at primary school. (A. know | B. knew | C. have known)
4. We ___ that restaurant last weekend, and the food was excellent. (A. tried | B. have tried | C. try)
5. Look at those dark clouds! It ___. (A. rains | B. is going to rain | C. has rained)
6. "The phone is ringing." "I ___ it." (A. answer | B. am answering | C. will answer)
7. How long ___ in this city? (A. have you lived | B. did you live | C. are you living)
8. The train to London ___ at 8:30 every morning. (A. is leaving | B. leaves | C. has left)
9. I can''t meet you this evening because I ___ dinner with my parents. We booked a table yesterday. (A. have | B. had | C. am having)
10. She ___ her homework yet, so she can''t go out. (A. hasn''t finished | B. didn''t finish | C. doesn''t finish)
11. We ___ to Singapore in 2023. (A. have travelled | B. travelled | C. travel)
12. He normally works from home, but this week he ___ in the office. (A. works | B. has worked | C. is working)
13. Have you ever ___ Vietnamese food? (A. tried | B. try | C. trying)
14. My parents ___ married for twenty-five years and still live together. (A. are | B. have been | C. were)
15. I ___ my keys yesterday, but I found them this morning. (A. have lost | B. lose | C. lost)
16. We''ve already bought the tickets. We ___ a football match tomorrow. (A. are going to watch | B. watched | C. have watched)
17. I think people ___ more electric vehicles in the future. (A. are using | B. will use | C. have used)
18. At the moment, I ___ for my English exam. (A. prepare | B. prepared | C. am preparing)
19. This is the first time I ___ an online course. (A. have taken | B. took | C. take)
20. She ___ coffee, so she always orders tea. (A. isn''t liking | B. doesn''t like | C. hasn''t liked)',
    'Đáp án Nhóm 1: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B. (Câu 9: đã đặt bàn -> HTTD; Câu 12: this week tạm thời -> HTTD; Câu 20: like là động từ trạng thái -> HTĐ).'
);

-- -----------------------------------------------------------------------------
-- LESSON 221: Nhóm 2 (Điều kiện loại 1) & Nhóm 3 (Can, Could, Be able to, May)
-- -----------------------------------------------------------------------------
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (
    221, 'GRAMMAR_VOCAB', 1, 'grammar',
    'Ôn tập Ngữ pháp B1–B2 — Nhóm 2 & 3: Điều kiện loại 1 & Can/Could/Be able to/May (40 câu)',
    'B1', 'PUBLISHED',
    'Nắm chắc cấu trúc câu điều kiện loại 1 (If / Unless) và phân biệt cách dùng can, could, be able to, may kèm 40 câu trắc nghiệm.',
    '1. Điều kiện loại 1: If + Hiện tại đơn, S + will/can/may + V (dù nói về tương lai, mệnh đề If vẫn chia Hiện tại đơn; Unless = If ... not).
2. Sau can / could / may dùng V nguyên mẫu không to; sau able bắt buộc có to (be able to + V).
3. Thành công trong một tình huống cụ thể ở quá khứ dùng was/were able to (không dùng could).',
    '- Viết "If it will rain..." (SAI -> If it rains).
- Viết "will can" hoặc "won''t can" (SAI -> will be able to / won''t be able to).
- Quên chia số ít ở mệnh đề if (If the hotel has, If my brother gets).',
    'Curated from Google Docs: Ôn tập ngữ pháp Aptis B1–B2 (220 câu)'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    221, 1, 'Nhóm 2: Điều kiện loại 1 — Lý thuyết & 20 câu bài tập',
    'Công thức: If + hiện tại đơn, S + will/can/may + V. Dùng cho điều kiện có khả năng xảy ra ở hiện tại/tương lai. Unless = if ... not.

1. If it ___ tomorrow, we''ll stay at home. (A. rains | B. will rain | C. rained)
2. You''ll improve your pronunciation if you ___ regularly. (A. practised | B. practise | C. will practise)
3. If she finishes work early, she ___ us for dinner. (A. joins | B. joined | C. will join)
4. If you don''t leave now, you ___ the bus. (A. will miss | B. missed | C. miss)
5. We can go for a walk if the weather ___ nice. (A. will be | B. is | C. was)
6. If you ___ any questions, please ask the teacher. (A. will have | B. had | C. have)
7. Unless you study, you ___ the test. (A. may fail | B. failed | C. fail)
8. If my brother ___ the job, he will move to Hanoi. (A. will get | B. gets | C. got)
9. If we take a taxi, we ___ there on time. (A. get | B. got | C. will get)
10. You won''t understand the lesson unless you ___ attention. (A. pay | B. will pay | C. paid)
11. If I ___ enough money this month, I''ll buy a new book. (A. saved | B. save | C. will save)
12. If the shop ___ closed, we''ll come back tomorrow. (A. will be | B. were | C. is)
13. If she doesn''t feel better, she ___ a doctor. (A. will see | B. saw | C. sees)
14. Your plants will die if you ___ them. (A. won''t water | B. don''t water | C. didn''t water)
15. If you finish the report today, I ___ it tomorrow morning. (A. checked | B. check | C. will check)
16. Unless it rains, we ___ a picnic in the park. (A. will have | B. had | C. have had)
17. If the hotel ___ available rooms, we''ll book one. (A. will have | B. has | C. had)
18. If you ___ the instructions carefully, you won''t make so many mistakes. (A. will read | B. readed | C. read)
19. We''ll cancel the trip if there ___ a storm. (A. is | B. will be | C. was)
20. If you need help with your luggage, I ___ you. (A. helped | B. can help | C. helping)',
    'Đáp án Nhóm 2: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B.'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    221, 2, 'Nhóm 3: Can, Could, Be able to, May — Lý thuyết & 20 câu bài tập',
    '• Can + V: khả năng hiện tại hoặc cho phép.
• Could + V: khả năng chung trong quá khứ hoặc yêu cầu lịch sự.
• Be able to + V: dùng được ở mọi thì (will be able to, was/were able to cho thành công cụ thể trong quá khứ).
• May + V: khả năng có thể xảy ra (chưa chắc chắn) hoặc xin phép trang trọng.

1. My grandmother ___ speak three languages when she was young. (A. could | B. can | C. may)
2. I''m not sure, but our teacher ___ give us a test tomorrow. (A. mustn''t | B. may | C. can''t)
3. ___ you help me carry this suitcase, please? (A. Are | B. Do | C. Could)
4. After several attempts, she ___ open the locked door. (A. was able to | B. could to | C. can to)
5. I ___ swim, but I can''t dive. (A. am able | B. can | C. may to)
6. We won''t ___ attend the meeting because we''ll be travelling. (A. can | B. could | C. be able to)
7. ___ I ask you a question, Professor? (A. May | B. Able | C. Am)
8. When I was five, I ___ ride a bicycle without help. (A. can | B. could | C. will)
9. She isn''t answering her phone. She ___ be busy. (A. is able | B. could to | C. may)
10. If you finish early, you ___ leave before five. (A. can | B. are able | C. could to)
11. I hope I''ll ___ speak English more confidently next year. (A. can | B. be able to | C. could)
12. He ___ play the piano very well now. (A. able to | B. could to | C. can)
13. The meeting ___ take longer than expected, so don''t make other plans yet. (A. may | B. able to | C. can to)
14. I''m sorry, but I ___ hear you. Could you speak louder? (A. am not able | B. can''t | C. don''t can)
15. ___ you possibly send me the file this afternoon? (A. Are | B. Do | C. Could)
16. The road was blocked, but we ___ find another way to the airport. (A. were able to | B. can | C. may)
17. She ___ come to the party; she hasn''t decided yet. (A. is able | B. may | C. could to)
18. They weren''t ___ access the website yesterday. (A. can | B. could | C. able to)
19. ___ I use your phone for a moment? (A. Can | B. Am able | C. Do)
20. Students will ___ check their results online next week. (A. can | B. be able to | C. could)',
    'Đáp án Nhóm 3: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B. (Câu 4 & 16: thành công trong tình huống quá khứ cụ thể -> was/were able to).'
);

-- -----------------------------------------------------------------------------
-- LESSON 222: Nhóm 4 (Bị động HTĐ & QKĐ) & Nhóm 5 (Mệnh đề quan hệ xác định)
-- -----------------------------------------------------------------------------
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (
    222, 'GRAMMAR_VOCAB', 1, 'grammar',
    'Ôn tập Ngữ pháp B1–B2 — Nhóm 4 & 5: Bị động HTĐ/QKĐ & Mệnh đề quan hệ (40 câu)',
    'B1', 'PUBLISHED',
    'Luyện nhận diện câu bị động Hiện tại đơn / Quá khứ đơn và phân biệt chuẩn who, which, that, where, whose trong mệnh đề quan hệ xác định (40 câu).',
    '1. Bị động: Xác định chủ ngữ chịu tác động -> tìm dấu hiệu thời gian để chia be (am/is/are cho HTĐ, was/were cho QKĐ) -> sau be luôn là V3.
2. Mệnh đề quan hệ: who (người), which (vật), that (người/vật), where (nơi diễn ra hành động), whose + danh từ (sở hữu).
3. Phân biệt nhanh: The café where we met (nơi gặp nhau) vs The café which/that we visited (visited cần tân ngữ -> dùng which/that, KHÔNG dùng where).',
    '- Quên V3 sau be (is speak -> is spoken; was grow -> is grown).
- Nhầm where với which/that khi động từ phía sau còn thiếu tân ngữ (The café that we visited).
- Nhầm whose với who khi phía sau là danh từ thuộc sở hữu (whose father, whose bag, whose desk).',
    'Curated from Google Docs: Ôn tập ngữ pháp Aptis B1–B2 (220 câu)'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    222, 1, 'Nhóm 4: Bị động Hiện tại đơn & Quá khứ đơn — Lý thuyết & 20 câu bài tập',
    '• Hiện tại đơn bị động: S + am/is/are + V3 (every day, every morning, nowadays, on Mondays).
• Quá khứ đơn bị động: S + was/were + V3 (yesterday, last night, in 2020, last Friday).

1. English ___ in many countries around the world. (A. is spoken | B. speaks | C. is speak)
2. These documents ___ yesterday afternoon. (A. are signed | B. were signed | C. signed)
3. The office ___ every evening. (A. cleans | B. was cleaned | C. is cleaned)
4. The new hospital ___ in 2020. (A. was opened | B. is opened | C. opened)
5. Many products ___ online nowadays. (A. sell | B. are sold | C. were selling)
6. The invitations ___ by email last Friday. (A. are sent | B. sent | C. were sent)
7. Coffee ___ in several countries in South America. (A. is grown | B. grows | C. was grow)
8. The windows ___ during the storm last night. (A. are broken | B. were broken | C. broke)
9. Breakfast ___ between 6:30 and 9:30 every day. (A. serves | B. was served | C. is served)
10. This painting ___ by a local artist in 2018. (A. was created | B. is created | C. created)
11. The results ___ on the school website every semester. (A. publish | B. are published | C. were publish)
12. My phone ___ on the bus yesterday. (A. is found | B. found | C. was found)
13. The letters ___ by the receptionist every morning. (A. are collected | B. collect | C. were collect)
14. The road ___ after the heavy rain last week. (A. is closed | B. was closed | C. closes)
15. A lot of rice ___ in this region. (A. grows | B. are grown | C. is grown)
16. The report ___ by the manager yesterday. (A. was checked | B. is checked | C. checked)
17. These rooms ___ for meetings on Mondays. (A. use | B. are used | C. was used)
18. Where ___ the first meeting held? (A. is | B. did | C. was)
19. How often ___ these machines inspected? (A. are | B. do | C. were)
20. The tickets ___ within an hour after they went on sale. (A. are sold | B. were sold | C. sell)',
    'Đáp án Nhóm 4: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B.'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    222, 2, 'Nhóm 5: Mệnh đề quan hệ xác định — Lý thuyết & 20 câu bài tập',
    'Who (người), which (vật), that (người hoặc vật trong mệnh đề xác định), where (nơi chốn), whose (sở hữu + N).

1. The woman ___ works at the reception desk is very helpful. (A. who | B. whose | C. where)
2. This is the restaurant ___ we had dinner last night. (A. who | B. where | C. whose)
3. I bought a laptop ___ has a long battery life. (A. where | B. whose | C. which)
4. The student ___ father is a doctor wants to study medicine. (A. whose | B. who | C. where)
5. The man ___ called you this morning is my manager. (A. where | B. who | C. whose)
6. That''s the hotel ___ we stayed during our holiday. (A. which | B. who | C. where)
7. The phone ___ I bought last month is already broken. (A. that | B. where | C. whose)
8. Do you know the woman ___ bag was stolen? (A. which | B. whose | C. where)
9. The students ___ passed the test will receive a certificate. (A. where | B. whose | C. who)
10. The book ___ you lent me was very interesting. (A. which | B. where | C. whose)
11. This is the park ___ children often play after school. (A. who | B. where | C. whose)
12. I met someone ___ sister works at my company. (A. which | B. where | C. whose)
13. The café ___ we visited yesterday has excellent coffee. (A. that | B. where | C. whose)
14. The doctor ___ treated my mother was very kind. (A. where | B. who | C. whose)
15. That is the company ___ my brother works. (A. which | B. whose | C. where)
16. The computer ___ stopped working belongs to the school. (A. which | B. where | C. whose)
17. The employee ___ desk is near the window is on holiday. (A. who | B. whose | C. where)
18. We need a person ___ can speak both English and Japanese. (A. whose | B. where | C. who)
19. The film ___ we watched last night was based on a true story. (A. that | B. where | C. whose)
20. I''d like to find a place ___ I can study quietly. (A. who | B. where | C. whose)',
    'Đáp án Nhóm 5: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B. (Câu 13: visited cần tân ngữ -> that).'
);

-- -----------------------------------------------------------------------------
-- LESSON 223: Nhóm 6 (Mạo từ a / an / the / Ø)
-- -----------------------------------------------------------------------------
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (
    223, 'GRAMMAR_VOCAB', 1, 'grammar',
    'Ôn tập Ngữ pháp B1–B2 — Nhóm 6: Mạo từ a / an / the / Ø (20 câu)',
    'B1', 'PUBLISHED',
    'Phân biệt chính xác cách chọn a/an theo âm đọc, the cho đối tượng xác định/duy nhất/so sánh nhất và không dùng mạo từ (Ø) kèm 20 câu bài tập.',
    '1. Chọn a / an theo ÂM ĐỌC (không theo chữ cái): a university (/juː/), an hour (/aʊ/), an honest person (/ɒ/).
2. Dùng the khi: đã nhắc lại (a book -> the book), duy nhất (the sun), so sánh nhất (the best), nhạc cụ (play the piano), hoặc xác định rõ trong ngữ cảnh (the window, the phone I left on the table).
3. Không mạo từ (Ø): danh từ không đếm được/số nhiều nói chung (Water is essential, Students need sleep), bữa ăn (have lunch), quốc gia số ít (France), cụm cố định (go to work).',
    '- Viết "an university" (SAI -> a university) hoặc "a hour / a honest person" (SAI -> an hour / an honest person).
- Dùng "the" trước danh từ nói chung (The water is essential -> Water is essential).
- Dùng "the" trước bữa ăn (have the lunch -> have lunch) hoặc go to the work (-> go to work).',
    'Curated from Google Docs: Ôn tập ngữ pháp Aptis B1–B2 (220 câu)'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    223, 1, 'Nhóm 6: Mạo từ — Lý thuyết & 20 câu bài tập',
    '1. She wants to become ___ engineer. (A. an | B. a | C. the)
2. I bought a book yesterday. ___ book is about travel. (A. A | B. The | C. Ø)
3. My brother studies at ___ university in Hanoi. (A. an | B. the | C. a)
4. We waited for ___ hour before the bus arrived. (A. an | B. a | C. the)
5. ___ water is essential for life. (A. A | B. Ø | C. The)
6. This is ___ best restaurant I''ve ever visited. (A. a | B. an | C. the)
7. I need ___ pen to fill in this form. Do you have one? (A. a | B. an | C. the)
8. Could you close ___ window, please? It''s cold in here. (A. a | B. the | C. an)
9. My sister can play ___ piano. (A. a | B. an | C. the)
10. We usually have ___ lunch at noon. (A. Ø | B. a | C. the)
11. He works as ___ English teacher. (A. a | B. an | C. the)
12. I visited ___ France for the first time last year. (A. a | B. the | C. Ø)
13. ___ sun rises in the east. (A. The | B. A | C. An)
14. She bought ___ umbrella because it was raining. (A. a | B. an | C. the)
15. ___ students need enough sleep to learn effectively. (A. A | B. The | C. Ø)
16. We stayed in ___ small hotel near the beach. (A. a | B. an | C. Ø)
17. I can''t find my phone. Have you seen ___ phone I left on the table? (A. a | B. the | C. an)
18. My father goes to ___ work by bus. (A. a | B. the | C. Ø)
19. She is ___ honest person who always tells the truth. (A. an | B. a | C. the)
20. I''d like to adopt ___ cat from an animal shelter. (A. an | B. a | C. the)',
    'Đáp án Nhóm 6: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B. (Câu 3 & 4: a university, an hour theo âm đầu).'
);

-- -----------------------------------------------------------------------------
-- LESSON 224: Phần B — Nhóm 7 (Điều kiện 0 & 2) & Nhóm 8 (Modal & Bị động Modal)
-- -----------------------------------------------------------------------------
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (
    224, 'GRAMMAR_VOCAB', 1, 'grammar',
    'Ôn tập Ngữ pháp B1–B2 — Nhóm 7 & 8: Điều kiện loại 0/2 & Modal Verbs + Bị động Modal (40 câu)',
    'B2', 'PUBLISHED',
    'Phân biệt câu điều kiện loại 0 (quy luật) với loại 2 (giả định trái thực tế), phân biệt mustn''t vs don''t have to và bị động với động từ khuyết thiếu (40 câu).',
    '1. Loại 0 (sự thật/quy luật): If + HTĐ, HTĐ (If you heat ice, it melts).
2. Loại 2 (giả định hiện tại/tương lai): If + QKĐ (were cho mọi ngôi ở If I were you), would/could + V. Không dùng would trong mệnh đề if.
3. Mustn''t = cấm tuyệt đối (prohibited, against the rules, confidential); Don''t have to = không bắt buộc/không cần thiết.
4. Bị động Modal: Modal (must/should/can/may/will) + be + V3.',
    '- Nhầm mustn''t với don''t have to (bẫy phổ biến nhất phần Modal Aptis).
- Quên "be" trong bị động Modal (must submitted -> must be submitted).
- Quên "to" sau ought (ought to check, KHÔNG dùng should to).',
    'Curated from Google Docs: Ôn tập ngữ pháp Aptis B1–B2 (220 câu)'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    224, 1, 'Nhóm 7: Điều kiện loại 0 & loại 2 — Lý thuyết & 20 câu bài tập',
    '• Loại 0: If + HTĐ, HTĐ (quy luật khoa học, thói quen luôn đúng).
• Loại 2: If + QKĐ, would/could + V (giả định không có thật ở hiện tại; lời khuyên If I were you).

1. If you heat ice, it ___. (A. melts | B. will melt | C. would melt)
2. If I ___ more free time, I would learn Spanish. (A. have | B. had | C. will have)
3. If people don''t drink enough water, they ___ thirsty. (A. would feel | B. will felt | C. feel)
4. If I were you, I ___ to the teacher about the problem. (A. would talk | B. talk | C. will talk)
5. Plants die if they ___ enough water. (A. wouldn''t get | B. don''t get | C. didn''t get)
6. If she lived closer to the office, she ___ to work. (A. walks | B. will walk | C. could walk)
7. If you mix blue and yellow, you ___ green. (A. get | B. would get | C. got)
8. What would you do if you ___ a large amount of money? (A. win | B. won | C. will win)
9. If you press this button, the machine ___. (A. would stop | B. stopped | C. stops)
10. If we ___ a car, we could visit our grandparents more often. (A. had | B. have | C. will have)
11. If it rains, the streets usually ___ wet. (A. would get | B. get | C. got)
12. I would travel more if plane tickets ___ cheaper. (A. are | B. will be | C. were)
13. If you don''t charge your phone, the battery eventually ___. (A. runs out | B. would run out | C. ran out)
14. If he ___ English better, he could apply for the job. (A. speaks | B. spoke | C. will speak)
15. If I ___ the answer, I would tell you. (A. know | B. will know | C. knew)
16. If babies are hungry, they often ___. (A. cry | B. cried | C. would cry)
17. She would feel healthier if she ___ more exercise. (A. does | B. did | C. will do)
18. If water reaches 100°C at normal atmospheric pressure, it ___. (A. would boil | B. boiled | C. boils)
19. If they had a bigger house, they ___ a dog. (A. would get | B. get | C. got)
20. If I ___ you, I''d check the answer again. (A. am | B. were | C. will be)',
    'Đáp án Nhóm 7: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B.'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    224, 2, 'Nhóm 8: Should, Ought to, Must, Have to & Bị động Modal — Lý thuyết & 20 câu bài tập',
    '• Should / ought to + V: lời khuyên. Must / have to + V: nghĩa vụ.
• Mustn''t + V: cấm. Don''t have to + V: không cần thiết. Modal + be + V3: bị động.

1. You look tired. You ___ get some rest. (A. should | B. mustn''t | C. don''t have to)
2. Visitors ___ smoke inside the hospital. It is prohibited. (A. don''t have to | B. mustn''t | C. ought to)
3. You ___ bring your own food; lunch is provided free of charge. (A. mustn''t | B. should | C. don''t have to)
4. The application form must ___ before Friday. (A. be submitted | B. submit | C. submitted)
5. Employees ___ wear an identity card while they are in the building. It is company policy. (A. don''t have to | B. have to | C. mustn''t)
6. You ___ to check the instructions before using the machine. (A. should | B. must | C. ought)
7. These books can ___ from the library for two weeks. (A. be borrowed | B. borrow | C. borrowed)
8. I think you ___ apologise for being late. (A. mustn''t | B. should | C. don''t have to)
9. Students ___ use their phones during this exam. It is against the rules. (A. don''t have to | B. ought to | C. mustn''t)
10. The meeting room has already been cleaned, so we ___ clean it again. (A. don''t have to | B. mustn''t | C. should)
11. This problem should ___ as soon as possible. (A. solve | B. be solved | C. solved)
12. Passengers ___ show their passports before boarding. It is required. (A. mustn''t | B. don''t have to | C. have to)
13. You ___ eat more vegetables if you want a healthier diet. (A. should | B. mustn''t | C. don''t have to)
14. The documents may ___ online or by post. (A. send | B. be sent | C. sent)
15. You ___ bring pets into the museum; animals are prohibited. (A. don''t have to | B. ought to | C. mustn''t)
16. You ___ to speak to a doctor if the pain continues. (A. ought | B. should | C. must)
17. The results will ___ next week. (A. announce | B. be announced | C. announced)
18. We ___ hurry. The train doesn''t leave for another hour. (A. mustn''t | B. must | C. don''t have to)
19. You ___ tell anyone the password. It is confidential. (A. mustn''t | B. don''t have to | C. should)
20. All mobile phones must ___ off during the performance. (A. turn | B. be turned | C. turned)',
    'Đáp án Nhóm 8: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B.'
);

-- -----------------------------------------------------------------------------
-- LESSON 225: Phần B — Nhóm 9 (So sánh), Nhóm 10 (V-ing / To-V) & Nhóm 11 (Lượng từ)
-- -----------------------------------------------------------------------------
INSERT INTO lessons (id, skill, part_number, topic, title, estimated_level, status, summary, strategy_notes, common_mistakes, source_license) VALUES (
    225, 'GRAMMAR_VOCAB', 1, 'grammar',
    'Ôn tập Ngữ pháp B1–B2 — Nhóm 9, 10 & 11: So sánh, V-ing/To-V & Lượng từ (60 câu)',
    'B2', 'PUBLISHED',
    'Tổng hợp 3 chuyên đề dễ mất điểm vì bất cẩn: So sánh hơn/nhất/bằng, Gerund vs To-Infinitive và Lượng từ đếm được/không đếm được kèm 60 câu thực hành.',
    '1. So sánh: có than -> so sánh hơn; trong nhóm (in the class, of the three) -> the + so sánh nhất; sau as ... as dùng dạng nguyên mẫu.
2. V-ing vs To-V: enjoy/mind/avoid/suggest/finish/giới từ + V-ing (đặc biệt look forward to + V-ing); want/decide/hope/promise/plan/offer/need + to V.
3. Lượng từ: many / (a) few + N đếm được số nhiều; much / (a) little + N không đếm được (time, money, sugar, milk, traffic, information). Some cho khẳng định & lời mời (Could I have / Would you like); any cho phủ định & câu hỏi.',
    '- Dùng so sánh kép (more cheaper, more easier, gooder, badder).
- Viết "look forward to hear" (SAI -> look forward to hearing).
- Nhầm "a few / a little" (có một ít, đủ dùng) với "few / little" (rất ít, gần như không đủ).',
    'Curated from Google Docs: Ôn tập ngữ pháp Aptis B1–B2 (220 câu)'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    225, 1, 'Nhóm 9: So sánh hơn, nhất và bằng — Lý thuyết & 20 câu bài tập',
    'Tính từ ngắn: adj-er than / the adj-est. Tính từ dài: more adj than / the most adj. Bằng: (not) as + adj/adv + as. Bất quy tắc: good/well -> better -> the best; bad/badly -> worse -> the worst.

1. This exercise is ___ than the previous one. (A. more difficult | B. most difficult | C. difficultest)
2. My new phone is ___ than my old one. (A. more cheap | B. cheaper | C. cheapest)
3. She is the ___ student in the class. (A. more confident | B. confidenter | C. most confident)
4. This bag is not as ___ as that one. (A. expensive | B. more expensive | C. most expensive)
5. Today''s weather is ___ than yesterday''s. (A. gooder | B. better | C. best)
6. Of the three restaurants, this one is ___. (A. cheaper | B. cheap | C. the cheapest)
7. He drives more ___ than his brother. (A. carefully | B. careful | C. carefulest)
8. My apartment is ___ from the station than yours. (A. far | B. farther | C. the farthest)
9. This is the ___ film I''ve seen this year. (A. more interesting | B. interestinger | C. most interesting)
10. Her English is as ___ as her sister''s. (A. good | B. better | C. best)
11. Taking the train is often ___ than driving during rush hour. (A. convenienter | B. more convenient | C. most convenient)
12. This test was ___ than I expected. (A. easy | B. more easier | C. easier)
13. He is ___ person in our team. (A. the most experienced | B. more experienced | C. experiencedest)
14. I don''t work as ___ as my colleague. (A. harder | B. hard | C. hardest)
15. Your second essay is ___ than your first one. (A. good | B. best | C. better)
16. The blue dress is ___ than the red one. (A. less expensive | B. least expensive | C. less expensiver)
17. The traffic is ___ today than it was yesterday. (A. badder | B. worse | C. worst)
18. This room is not as ___ as the one upstairs. (A. larger | B. largest | C. large)
19. It was ___ day of our holiday. (A. the hottest | B. hotter | C. more hot)
20. Anna arrived ___ than the other guests. (A. earliest | B. earlier | C. more early)',
    'Đáp án Nhóm 9: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B.'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    225, 2, 'Nhóm 10: Gerund (V-ing) & To-Infinitive — Lý thuyết & 20 câu bài tập',
    'Enjoy, mind, avoid, suggest, finish + V-ing. Want, decide, hope, promise, plan, offer, need + to V. Sau giới từ + V-ing (interested in, good at, thank you for, look forward to). Stop smoking (bỏ hẳn) vs stop to smoke (dừng lại để hút).

1. I enjoy ___ films in my free time. (A. watching | B. to watch | C. watch)
2. She decided ___ a new language this year. (A. learning | B. to learn | C. learn)
3. Would you mind ___ the window? It''s hot in here. (A. open | B. to open | C. opening)
4. We hope ___ you again soon. (A. to see | B. seeing | C. see)
5. He avoids ___ coffee late at night. (A. to drink | B. drinking | C. drink)
6. They promised ___ the report by Monday. (A. finish | B. finishing | C. to finish)
7. She suggested ___ a taxi because it was raining. (A. taking | B. to take | C. take)
8. I''m interested in ___ more about the course. (A. learn | B. learning | C. to learn)
9. My parents plan ___ us next month. (A. visiting | B. visit | C. to visit)
10. Have you finished ___ the email? (A. writing | B. to write | C. write)
11. He wants ___ an appointment with the manager. (A. making | B. to make | C. make)
12. Thank you for ___ me with my homework. (A. help | B. to help | C. helping)
13. She is good at ___ problems quickly. (A. solving | B. to solve | C. solve)
14. We decided ___ at home because of the weather. (A. staying | B. to stay | C. stay)
15. I don''t mind ___ for a few minutes. (A. wait | B. to wait | C. waiting)
16. He offered ___ me to the airport. (A. to drive | B. driving | C. drive)
17. They avoided ___ about the problem. (A. to talk | B. talking | C. talk)
18. I look forward to ___ from you soon. (A. hear | B. to hear | C. hearing)
19. She stopped ___ because the doctor said it was bad for her health. (A. smoking | B. to smoke | C. smoke)
20. We need ___ the tickets before they sell out. (A. buying | B. to buy | C. buy)',
    'Đáp án Nhóm 10: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B. (Câu 18: look forward to + V-ing vì to là giới từ).'
);

INSERT INTO lesson_sections (lesson_id, sort_order, heading, content_vi, example_en) VALUES (
    225, 3, 'Nhóm 11: Lượng từ — Lý thuyết & 20 câu bài tập',
    'Many / a few / few + danh từ đếm được số nhiều. Much / a little / little + danh từ không đếm được. Some (khẳng định, lời mời/đề nghị); Any (câu hỏi, phủ định).

1. How ___ students are in your English class? (A. many | B. much | C. little)
2. We don''t have ___ time, so let''s take a taxi. (A. many | B. much | C. a few)
3. I have ___ close friends, and we meet every weekend. (A. a little | B. much | C. a few)
4. Could I have ___ water, please? (A. some | B. many | C. a few)
5. Are there ___ questions before we finish the lesson? (A. much | B. any | C. a little)
6. She added ___ sugar to her coffee, just enough to make it slightly sweet. (A. a few | B. many | C. a little)
7. There aren''t ___ seats left, so we should book now. (A. many | B. much | C. little)
8. We need ___ information before making a decision. (A. a few | B. some | C. many)
9. He has very ___ money left, so he can''t afford a taxi. (A. few | B. many | C. little)
10. Would you like ___ tea? (A. some | B. many | C. a few)
11. How ___ milk do we need for the recipe? (A. many | B. much | C. a few)
12. I haven''t received ___ emails from the company today. (A. much | B. a little | C. any)
13. There are ___ shops near my house, so I can easily buy groceries. (A. a few | B. a little | C. much)
14. There is very ___ traffic this morning, so the journey should be quick. (A. few | B. little | C. many)
15. We don''t have ___ eggs. Could you buy some? (A. much | B. little | C. any)
16. I have ___ time before the meeting, so we can have a quick chat. (A. a little | B. a few | C. many)
17. How ___ books did you borrow from the library? (A. much | B. many | C. little)
18. Very ___ people attended the meeting; most of the seats were empty. (A. little | B. much | C. few)
19. She bought ___ apples and a bottle of juice. (A. some | B. much | C. a little)
20. Do you have ___ experience working with children? (A. many | B. any | C. a few)',
    'Đáp án Nhóm 11: 1A 2B 3C 4A 5B 6C 7A 8B 9C 10A 11B 12C 13A 14B 15C 16A 17B 18C 19A 20B.'
);
