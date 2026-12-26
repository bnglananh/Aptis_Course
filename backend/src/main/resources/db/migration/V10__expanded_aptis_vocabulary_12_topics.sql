-- =============================================================================
-- V10: Expanded Aptis ESOL General Vocabulary Bank (+120 curated B1-B2 entries)
-- 10 new high-frequency words per topic across all 12 Aptis topics (IDs 301..420)
-- Sources: docs/materials/12_tu_vung_12_topic_reading_vocab.md,
--          14_tu_vung_can_thiet_cho_aptis.md, 20_aptis_reading_b1_b2_huong_dan_va_bai_luyen.md
-- =============================================================================

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (301, 'tuition fees', 'noun', '/tjuːˈɪʃ.ən fiːz/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (301, 1, 'học phí', 'Đại học, khóa học', 'Many students work part-time to help pay their tuition fees.', 'pay tuition fees, rising tuition fees');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (301, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (301, 'SYNONYM', 'course fees', 'Thường dùng ở số nhiều (fees).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (302, 'qualification', 'noun', '/ˌkwɒl.ɪ.fɪˈkeɪ.ʃən/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (302, 1, 'bằng cấp, trình độ chuyên môn', 'Học vấn, tuyển dụng', 'You need a recognised qualification to teach at this school.', 'gain a qualification, academic qualification');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (302, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (302, 'SYNONYM', 'credential', 'Dùng cho cả bằng đại học lẫn chứng chỉ nghề.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (303, 'revise', 'verb', '/rɪˈvaɪz/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (303, 1, 'ôn tập (cho kỳ thi)', 'Thi cử (Anh-Anh)', 'I need to revise all my grammar notes before Friday''s test.', 'revise for an exam, revise thoroughly');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (303, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (303, 'SYNONYM', 'review', 'Anh-Anh dùng revise; Anh-Mỹ hay dùng review.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (304, 'lecture', 'noun', '/ˈlek.tʃər/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (304, 1, 'bài giảng đại học', 'Giảng đường', 'Over two hundred students attended the morning lecture on history.', 'attend a lecture, give a lecture');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (304, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (304, 'SYNONYM', 'talk', 'Lecture mang tính học thuật tại đại học.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (305, 'graduate', 'verb', '/ˈɡrædʒ.u.eɪt/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (305, 1, 'tốt nghiệp đại học', 'Học vấn', 'She will graduate from university with a degree in economics.', 'graduate from university, fresh graduate');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (305, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (305, 'SYNONYM', 'complete a degree', 'Đi với giới từ from (graduate from).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (306, 'campus', 'noun', '/ˈkæm.pəs/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (306, 1, 'khuôn viên trường đại học', 'Đời sống sinh viên', 'Living on campus saves me a lot of commuting time.', 'live on campus, university campus');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (306, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (306, 'SYNONYM', 'university grounds', 'Dùng giới từ on (on campus).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (307, 'research', 'noun', '/rɪˈsɜːtʃ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (307, 1, 'nghiên cứu (không đếm được)', 'Học thuật', 'Our group carried out research on renewable energy.', 'carry out research, do research on');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (307, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (307, 'SYNONYM', 'study', 'Không đếm được — không viết ''a research'' hay ''researches''.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (308, 'attend', 'verb', '/əˈtend/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (308, 1, 'tham dự, có mặt', 'Lớp học, hội thảo', 'All students are expected to attend classes regularly.', 'attend a class, attend a workshop');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (308, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (308, 'SYNONYM', 'participate in', 'Attend không đi với giới từ ''to'' (attend class, không dùng attend to class).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (309, 'feedback', 'noun', '/ˈfiːd.bæk/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (309, 1, 'phản hồi, góp ý (không đếm được)', 'Học tập, công việc', 'The tutor gave us constructive feedback on our essays.', 'give feedback, constructive feedback');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (309, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (309, 'SYNONYM', 'comments', 'Danh từ không đếm được.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (310, 'self-discipline', 'noun', '/ˌselfˈdɪs.ə.plɪn/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (310, 1, 'tính tự giác, kỷ luật bản thân', 'Tự học, học online', 'Online learning requires strong self-discipline and time management.', 'develop self-discipline, require self-discipline');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (310, 1);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (310, 'SYNONYM', 'self-control', 'Rất hay xuất hiện trong Reading/Writing về học online.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (311, 'employer', 'noun', '/ɪmˈplɔɪ.ər/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (311, 1, 'người sử dụng lao động, công ty', 'Tuyển dụng', 'My employer allowed me time off to take the English exam.', 'prospective employer, supportive employer');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (311, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (311, 'ANTONYM', 'employee', 'Employer = chủ; employee = nhân viên.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (312, 'salary', 'noun', '/ˈsæl.ər.i/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (312, 1, 'lương cố định (theo tháng/năm)', 'Thu nhập', 'The job offers an attractive monthly salary and health insurance.', 'monthly salary, starting salary');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (312, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (312, 'SYNONYM', 'pay', 'Phân biệt với wage (lương trả theo giờ/tuần).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (313, 'wage', 'noun', '/weɪdʒ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (313, 1, 'tiền công (theo giờ/tuần)', 'Việc làm bán thời gian', 'Many students earn an hourly wage working at cafés.', 'hourly wage, minimum wage');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (313, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (313, 'SYNONYM', 'earnings', 'Thường dùng cho việc tính theo giờ hoặc lao động phổ thông.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (314, 'retire', 'verb', '/rɪˈtaɪər/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (314, 1, 'nghỉ hưu', 'Sự nghiệp', 'My uncle plans to retire at sixty and move to the countryside.', 'retire early, retirement age');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (314, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (314, 'SYNONYM', 'step down', 'Đi với giới từ at + tuổi hoặc from + công việc.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (315, 'contract', 'noun', '/ˈkɒn.trækt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (315, 1, 'hợp đồng lao động', 'Công sở', 'Read the terms carefully before you sign the contract.', 'sign a contract, full-time contract');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (315, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (315, 'SYNONYM', 'agreement', 'Trọng âm rơi âm 1 khi là danh từ.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (316, 'shift', 'noun', '/ʃɪft/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (316, 1, 'ca làm việc', 'Lịch làm việc', 'People who work evening shifts often miss community classes.', 'night shift, work in shifts');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (316, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (316, 'SYNONYM', 'work period', 'Hay gặp trong Reading về cân bằng cuộc sống.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (317, 'freelance', 'adjective', '/ˈfriː.lɑːns/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (317, 1, 'làm việc tự do (không cố định 1 công ty)', 'Xu hướng nghề nghiệp', 'She works as a freelance designer so she can set her own schedule.', 'freelance writer, work freelance');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (317, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (317, 'SYNONYM', 'self-employed', 'Dùng nhiều trong Writing/Speaking về công việc hiện đại.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (318, 'deal with', 'verb', '/diːl wɪð/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (318, 1, 'xử lý, giải quyết', 'Công việc, khách hàng', 'Receptionists have to deal with customer complaints politely.', 'deal with complaints, deal with a problem');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (318, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (318, 'SYNONYM', 'handle', 'Cụm động từ cốt lõi trong Aptis Part 1.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (319, 'collaboration', 'noun', '/kəˌlæb.əˈreɪ.ʃən/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (319, 1, 'sự hợp tác, phối hợp nhóm', 'Môi trường làm việc', 'Effective collaboration between departments improves productivity.', 'close collaboration, team collaboration');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (319, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (319, 'SYNONYM', 'teamwork', 'Từ ăn điểm B2 cho Speaking/Writing về làm việc nhóm.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (320, 'remote work', 'noun', '/rɪˈməʊt wɜːk/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (320, 1, 'làm việc từ xa', 'Công việc hiện đại', 'Remote work removes the daily commute and saves time.', 'remote work policy, work remotely');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (320, 2);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (320, 'SYNONYM', 'working from home', 'Chủ đề rất phổ biến trong Reading Part 3 & 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (321, 'performance', 'noun', '/pəˈfɔː.məns/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (321, 1, 'buổi biểu diễn, màn trình diễn', 'Nghệ thuật, giải trí', 'All mobile phones must be turned off during the performance.', 'live performance, give a performance');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (321, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (321, 'SYNONYM', 'show', 'Cũng dùng trong công việc với nghĩa ''hiệu suất''.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (322, 'coach', 'noun', '/kəʊtʃ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (322, 1, 'huấn luyện viên', 'Thể thao', 'Our football coach encouraged us to practise every morning.', 'sports coach, head coach');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (322, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (322, 'SYNONYM', 'trainer', 'Lưu ý nghĩa khác: xe khách đường dài (travel by coach).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (323, 'referee', 'noun', '/ˌref.əˈriː/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (323, 1, 'trọng tài', 'Thể thao', 'The referee blew the whistle to end the match.', 'match referee, fair referee');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (323, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (323, 'SYNONYM', 'umpire', 'Bóng đá dùng referee; tennis/cricket dùng umpire.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (324, 'defeat', 'verb', '/dɪˈfiːt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (324, 1, 'đánh bại', 'Thi đấu', 'Our university team defeated last year''s champions 2–1.', 'defeat an opponent, suffer a defeat');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (324, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (324, 'SYNONYM', 'beat', 'Defeat trang trọng hơn beat.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (325, 'draw', 'noun', '/drɔː/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (325, 1, 'trận hòa, tỷ số hòa', 'Thể thao', 'Neither team scored in the second half, so the match ended in a draw.', 'end in a draw, scoreless draw');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (325, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (325, 'SYNONYM', 'tie', 'Anh-Anh dùng draw; Anh-Mỹ dùng tie.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (326, 'plot', 'noun', '/plɒt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (326, 1, 'cốt truyện (phim, sách)', 'Đọc sách, điện ảnh', 'The novel has an exciting plot that kept me reading until midnight.', 'twisting plot, follow the plot');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (326, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (326, 'SYNONYM', 'storyline', 'Từ rất hay dùng trong Speaking Part 1 về sách/phim.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (327, 'cast', 'noun', '/kɑːst/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (327, 1, 'dàn diễn viên', 'Điện ảnh, sân khấu', 'The film features a talented cast of young actors.', 'supporting cast, all-star cast');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (327, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (327, 'SYNONYM', 'actors', 'Dùng để khen phim ở mức B2.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (328, 'membership', 'noun', '/ˈmem.bə.ʃɪp/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (328, 1, 'tư cách thành viên, thẻ hội viên', 'CLB, phòng gym', 'A student gym membership costs twenty pounds per month.', 'club membership, renew membership');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (328, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (328, 'SYNONYM', 'subscription', 'Rất thường gặp trong Writing Part 2 & 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (329, 'keen on', 'adjective', '/kiːn ɒn/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (329, 1, 'rất thích, say mê', 'Sở thích (Reading Part 3)', 'I am really keen on photography and outdoor hiking.', 'be keen on V-ing, keen photographer');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (329, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (329, 'SYNONYM', 'fond of', 'Cụm paraphrase kinh điển cho ''like'' trong Reading Part 3.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (330, 'recharge my batteries', 'phrase', '/riːˈtʃɑːdʒ maɪ ˈbæt.ər.iz/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (330, 1, 'nạp lại năng lượng, nghỉ ngơi phục hồi', 'Nghỉ dưỡng, giải trí', 'Spending a quiet weekend in the mountains helps me recharge my batteries.', 'help me recharge my batteries');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (330, 3);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (330, 'SYNONYM', 'refresh myself', 'Cụm tự nhiên giúp tăng điểm từ vựng Speaking/Writing.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (331, 'sightseeing', 'noun', '/ˈsaɪtˌsiː.ɪŋ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (331, 1, 'việc đi tham quan ngắm cảnh', 'Du lịch', 'We spent the whole afternoon going sightseeing in the old town.', 'go sightseeing, sightseeing tour');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (331, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (331, 'SYNONYM', 'touring', 'Luôn đi với go (go sightseeing).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (332, 'departure', 'noun', '/dɪˈpɑː.tʃər/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (332, 1, 'sự khởi hành', 'Sân bay, nhà ga', 'Please check the departure board before walking to your gate.', 'departure lounge, departure time');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (332, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (332, 'ANTONYM', 'arrival', 'Xuất hiện nhiều trong Listening & Reading Part 1.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (333, 'delay', 'noun', '/dɪˈleɪ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (333, 1, 'sự chậm trễ, trì hoãn', 'Giao thông, chuyến bay', 'There was a two-hour flight delay due to heavy fog.', 'flight delay, cause a delay');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (333, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (333, 'SYNONYM', 'postponement', 'Cũng là động từ (be delayed).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (334, 'timetable', 'noun', '/ˈtaɪmˌteɪ.bəl/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (334, 1, 'lịch trình tàu xe / thời khóa biểu', 'Giao thông, học tập', 'Let''s check the train timetable so we don''t miss the last service.', 'train timetable, fixed timetable');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (334, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (334, 'SYNONYM', 'schedule', 'Anh-Anh rất ưa dùng timetable.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (335, 'luggage', 'noun', '/ˈlʌɡ.ɪdʒ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (335, 1, 'hành lý (không đếm được)', 'Du lịch', 'Do not leave your luggage unattended in the airport.', 'pack luggage, hand luggage');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (335, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (335, 'SYNONYM', 'baggage', 'Không đếm được — không thêm ''s''.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (336, 'souvenir', 'noun', '/ˌsuː.vəˈnɪər/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (336, 1, 'quà lưu niệm', 'Du lịch', 'I bought some handmade souvenirs for my classmates in Hoi An.', 'buy souvenirs, souvenir shop');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (336, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (336, 'SYNONYM', 'keepsake', 'Hay xuất hiện trong Speaking Part 1 & Part 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (337, 'traffic congestion', 'noun', '/ˈtræf.ɪk kənˈdʒes.tʃən/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (337, 1, 'tình trạng ùn tắc giao thông', 'Đô thị, giao thông', 'Improving bus routes can reduce traffic congestion during rush hour.', 'reduce traffic congestion, severe congestion');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (337, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (337, 'SYNONYM', 'traffic jam', 'Trang trọng hơn traffic jam — rất hợp Writing Part 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (338, 'broaden my horizons', 'phrase', '/ˈbrɔː.dən maɪ həˈraɪ.zənz/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (338, 1, 'mở rộng tầm mắt, hiểu biết', 'Du lịch, văn hóa', 'Travelling to new regions helps young people broaden their horizons.', 'broaden your horizons');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (338, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (338, 'SYNONYM', 'expand my worldview', 'Cụm B2 chuẩn cho Speaking Part 4 chủ đề Travel.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (339, 'amend', 'verb', '/əˈmend/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (339, 1, 'điều chỉnh, sửa đổi (đơn đặt chỗ)', 'Khách sạn, dịch vụ', 'Please contact reception if you wish to amend your booking.', 'amend a booking, amend a reservation');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (339, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (339, 'SYNONYM', 'modify', 'Từ vựng B2 trong email khách sạn Reading Part 1.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (340, 'scenery', 'noun', '/ˈsiː.nər.i/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (340, 1, 'phong cảnh thiên nhiên (không đếm được)', 'Du lịch', 'Travelling by train lets you relax and enjoy the mountain scenery.', 'enjoy the scenery, breathtaking scenery');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (340, 4);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (340, 'SYNONYM', 'landscape', 'Không đếm được — không viết ''sceneries''.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (341, 'browse', 'verb', '/braʊz/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (341, 1, 'duyệt web, xem lướt', 'Internet, mua sắm', 'Many consumers browse online reviews before buying a new phone.', 'browse the internet, browse websites');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (341, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (341, 'SYNONYM', 'surf', 'Dùng được cả khi lướt web lẫn xem hàng trong tiệm.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (342, 'install', 'verb', '/ɪnˈstɔːl/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (342, 1, 'cài đặt (ứng dụng, thiết bị)', 'Công nghệ', 'You should install the latest security update on your laptop.', 'install an app, install software');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (342, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (342, 'SYNONYM', 'set up', 'Đi cùng software, app, program.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (343, 'gadget', 'noun', '/ˈɡædʒ.ɪt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (343, 1, 'thiết bị công nghệ nhỏ gọn', 'Công nghệ đời sống', 'A smartwatch is the next gadget I would like to buy.', 'electronic gadget, useful gadget');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (343, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (343, 'SYNONYM', 'device', 'Rất hay xuất hiện trong Writing Part 3.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (344, 'broadcast', 'verb', '/ˈbrɔːd.kɑːst/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (344, 1, 'phát sóng (truyền hình, radio)', 'Truyền thông', 'The final match will be broadcast live on national television.', 'broadcast live, news broadcast');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (344, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (344, 'SYNONYM', 'transmit', 'Quá khứ và V3 vẫn là broadcast.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (345, 'headline', 'noun', '/ˈhed.laɪn/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (345, 1, 'tiêu đề bài báo', 'Báo chí', 'I only had time to scan the main headlines this morning.', 'make headlines, newspaper headline');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (345, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (345, 'SYNONYM', 'title', 'Phân biệt với heading (tiêu đề đoạn văn trong Reading Part 4).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (346, 'privacy', 'noun', '/ˈprɪv.ə.si/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (346, 1, 'quyền riêng tư', 'An toàn mạng, đời sống', 'Users should check their privacy settings on social media.', 'protect privacy, privacy policy');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (346, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (346, 'SYNONYM', 'confidentiality', 'Chủ đề trọng tâm trong Reading Part 4 & Speaking.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (347, 'distraction', 'noun', '/dɪˈstræk.ʃən/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (347, 1, 'sự xao nhãng, yếu tố gây mất tập trung', 'Học tập, công nghệ', 'Constant phone notifications are a major distraction while studying.', 'avoid distractions, cause distraction');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (347, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (347, 'SYNONYM', 'interruption', 'Rất hữu ích cho Reading Part 3 & Writing.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (348, 'accessible', 'adjective', '/əkˈses.ə.bəl/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (348, 1, 'dễ tiếp cận, dễ sử dụng', 'Công nghệ, dịch vụ', 'Captions make online videos more accessible to all learners.', 'easily accessible, accessible website');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (348, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (348, 'SYNONYM', 'reachable', 'Xuất hiện trong Reading Part 4 chủ đề Technology.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (349, 'cyberbullying', 'noun', '/ˈsaɪ.bəˌbʊl.i.ɪŋ/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (349, 1, 'bắt nạt trên mạng', 'Mạng xã hội', 'Schools need clear rules to prevent cyberbullying among teenagers.', 'prevent cyberbullying, online harassment');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (349, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (349, 'SYNONYM', 'online bullying', 'Từ B2 đắt giá cho Speaking/Writing về mạng xã hội.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (350, 'anonymous', 'adjective', '/əˈnɒn.ɪ.məs/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (350, 1, 'ẩn danh', 'Internet, khảo sát', 'Some anonymous users leave negative comments online.', 'anonymous feedback, remain anonymous');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (350, 5);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (350, 'SYNONYM', 'unnamed', 'Trọng âm rơi âm tiết thứ 2.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (351, 'treatment', 'noun', '/ˈtriːt.mənt/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (351, 1, 'sự điều trị y tế', 'Y tế', 'He is receiving medical treatment for a knee injury.', 'receive treatment, medical treatment');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (351, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (351, 'SYNONYM', 'therapy', 'Đi với động từ receive / undergo.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (352, 'infection', 'noun', '/ɪnˈfek.ʃən/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (352, 1, 'sự nhiễm trùng', 'Sức khỏe', 'Washing your hands regularly helps prevent infection.', 'prevent infection, throat infection');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (352, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (352, 'SYNONYM', 'illness', 'Hay gặp cùng symptom và prescription.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (353, 'injury', 'noun', '/ˈɪn.dʒər.i/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (353, 1, 'chấn thương', 'Thể thao, sức khỏe', 'A minor knee injury interrupted his running routine for two weeks.', 'suffer an injury, sports injury');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (353, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (353, 'SYNONYM', 'wound', 'Đi với động từ suffer / recover from.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (354, 'allergic', 'adjective', '/əˈlɜː.dʒɪk/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (354, 1, 'bị dị ứng', 'Sức khỏe, ẩm thực', 'Please tell the chef if you are allergic to peanuts.', 'be allergic to, allergic reaction');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (354, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (354, 'SYNONYM', 'sensitive to', 'Luôn đi với giới từ to.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (355, 'appointment', 'noun', '/əˈpɔɪnt.mənt/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (355, 1, 'lịch hẹn (khám bệnh, gặp mặt)', 'Y tế, công việc', 'I need to make an appointment with the dentist next week.', 'make an appointment, cancel an appointment');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (355, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (355, 'SYNONYM', 'booking', 'Collocation chuẩn: make an appointment.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (356, 'side effect', 'noun', '/ˈsaɪd ɪˌfekt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (356, 1, 'tác dụng phụ', 'Thuốc, y tế', 'This medicine is effective and rarely causes side effects.', 'cause side effects, mild side effect');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (356, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (356, 'SYNONYM', 'unwanted effect', 'Thường dùng ở số nhiều.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (357, 'get over', 'verb', '/ɡet ˈəʊ.vər/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (357, 1, 'khỏi bệnh, vượt qua', 'Sức khỏe, cảm xúc', 'It took her nearly a week to get over a bad cold.', 'get over a cold, get over a setback');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (357, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (357, 'SYNONYM', 'recover from', 'Cụm động từ hay kiểm tra trong Grammar & Vocab.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (358, 'wellbeing', 'noun', '/ˌwelˈbiː.ɪŋ/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (358, 1, 'sức khỏe thể chất và tinh thần toàn diện', 'Lối sống', 'Regular sleep and social connection are vital for mental wellbeing.', 'mental wellbeing, improve wellbeing');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (358, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (358, 'SYNONYM', 'welfare', 'Từ vựng B2 rất tốt cho Reading & Writing về Health.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (359, 'setback', 'noun', '/ˈset.bæk/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (359, 1, 'trở ngại, bước lùi tạm thời', 'Thói quen, mục tiêu', 'Knowing that setbacks are normal helps people stay motivated.', 'overcome a setback, face a setback');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (359, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (359, 'SYNONYM', 'obstacle', 'Xuất hiện trực tiếp trong bài Reading Part 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (360, 'routine', 'noun', '/ruːˈtiːn/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (360, 1, 'thói quen sinh hoạt đều đặn', 'Đời sống, sức khỏe', 'Small changes that fit your daily routine are easier to maintain.', 'daily routine, stick to a routine');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (360, 6);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (360, 'SYNONYM', 'habit', 'Collocation chuẩn: stick to / build a routine.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (361, 'pollution', 'noun', '/pəˈluː.ʃən/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (361, 1, 'sự ô nhiễm', 'Môi trường đô thị', 'Air pollution is one of the biggest problems in major cities.', 'air pollution, reduce pollution');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (361, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (361, 'SYNONYM', 'contamination', 'Không đếm được.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (362, 'climate change', 'noun', '/ˈklaɪ.mət tʃeɪndʒ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (362, 1, 'biến đổi khí hậu', 'Môi trường toàn cầu', 'Extreme weather events are closely linked to climate change.', 'tackle climate change, impact of climate change');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (362, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (362, 'SYNONYM', 'global warming', 'Đi với động từ tackle / combat.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (363, 'fossil fuel', 'noun', '/ˈfɒs.əl fjʊəl/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (363, 1, 'nhiên liệu hóa thạch (than, dầu)', 'Năng lượng', 'Countries are trying to reduce their dependence on fossil fuels.', 'burn fossil fuels, replace fossil fuels');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (363, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (363, 'ANTONYM', 'renewable energy', 'Cặp đối lập kinh điển với renewable energy.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (364, 'habitat', 'noun', '/ˈhæb.ɪ.tæt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (364, 1, 'môi trường sống tự nhiên', 'Động vật hoang dã', 'Deforestation destroys the natural habitat of many species.', 'natural habitat, protect habitats');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (364, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (364, 'SYNONYM', 'environment', 'Hay đi cùng endangered species.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (365, 'extinct', 'adjective', '/ɪkˈstɪŋkt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (365, 1, 'đã tuyệt chủng', 'Bảo tồn', 'Without conservation efforts, several rare animals could become extinct.', 'become extinct, go extinct');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (365, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (365, 'SYNONYM', 'wiped out', 'Phân biệt: endangered (nguy cơ) vs extinct (đã tuyệt chủng).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (366, 'flood', 'noun', '/flʌd/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (366, 1, 'lũ lụt', 'Thời tiết', 'Heavy rain caused severe floods in several coastal towns.', 'severe flood, flood warning');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (366, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (366, 'ANTONYM', 'drought', 'Cặp trái nghĩa thường gặp với drought (hạn hán).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (367, 'humid', 'adjective', '/ˈhjuː.mɪd/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (367, 1, 'ẩm ướt, oi bức', 'Thời tiết', 'Summers in northern Vietnam can be very hot and humid.', 'hot and humid, humid climate');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (367, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (367, 'ANTONYM', 'dry', 'Rất hữu ích khi mô tả thời tiết Việt Nam ở Speaking.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (368, 'breeze', 'noun', '/briːz/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (368, 1, 'cơn gió nhẹ dễ chịu', 'Thời tiết', 'A cool evening breeze made walking by the river very pleasant.', 'cool breeze, sea breeze');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (368, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (368, 'SYNONYM', 'gentle wind', 'Khác với storm (bão) hay gale (gió giật mạnh).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (369, 'eco-friendly', 'adjective', '/ˌiː.kəʊˈfrend.li/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (369, 1, 'thân thiện với môi trường', 'Lối sống xanh', 'Bringing a reusable bag is a simple eco-friendly habit.', 'eco-friendly products, eco-friendly transport');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (369, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (369, 'SYNONYM', 'environmentally friendly', 'Rất hay dùng trong Writing Part 4 về túi nhựa/giao thông.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (370, 'natural resources', 'noun', '/ˌnætʃ.ər.əl rɪˈzɔː.sɪz/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (370, 1, 'tài nguyên thiên nhiên', 'Môi trường', 'We must conserve natural resources for future generations.', 'conserve natural resources, limited resources');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (370, 7);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (370, 'SYNONYM', 'raw materials', 'Đi với conserve / protect / waste.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (371, 'discount', 'noun', '/ˈdɪs.kaʊnt/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (371, 1, 'khoản giảm giá, chiết khấu', 'Mua sắm', 'Students receive a twenty per cent discount at the local bookshop.', 'offer a discount, student discount');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (371, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (371, 'SYNONYM', 'price reduction', 'Collocation: offer / get a discount.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (372, 'budget', 'noun', '/ˈbʌdʒ.ɪt/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (372, 1, 'ngân sách, kế hoạch chi tiêu', 'Tài chính cá nhân', 'As a student, I always travel on a tight budget.', 'on a tight budget, stick to a budget');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (372, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (372, 'SYNONYM', 'spending plan', 'Rất hay dùng trong Speaking Part 1 chủ đề Money.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (373, 'reasonable', 'adjective', '/ˈriː.zən.ə.bəl/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (373, 1, 'hợp lý, phải chăng (giá cả/yêu cầu)', 'Mua sắm, dịch vụ', 'The restaurant serves fresh seafood at very reasonable prices.', 'reasonable price, reasonable risk');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (373, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (373, 'SYNONYM', 'affordable', 'Paraphrase quan trọng trong Reading.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (374, 'borrow', 'verb', '/ˈbɒr.əʊ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (374, 1, 'mượn (từ ai đó)', 'Tiền bạc, thư viện', 'You can borrow up to five books from the library for two weeks.', 'borrow money, borrow from a friend');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (374, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (374, 'ANTONYM', 'lend', 'Bẫy kinh điển Aptis: borrow FROM vs lend TO.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (375, 'lend', 'verb', '/lend/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (375, 1, 'cho mượn, cho vay', 'Tiền bạc, đồ dùng', 'If you don''t have a camera, the club can lend you one.', 'lend money to, lend a hand');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (375, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (375, 'ANTONYM', 'borrow', 'Quá khứ và V3 là lent.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (376, 'debt', 'noun', '/det/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (376, 1, 'khoản nợ', 'Tài chính', 'Careful budgeting helps young adults avoid getting into debt.', 'be in debt, pay off debt');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (376, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (376, 'SYNONYM', 'arrears', 'Chữ ''b'' là âm câm (/det/).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (377, 'loan', 'noun', '/ləʊn/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (377, 1, 'khoản vay (ngân hàng)', 'Tài chính', 'They took out a bank loan to start a small coffee shop.', 'take out a loan, student loan');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (377, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (377, 'SYNONYM', 'credit', 'Collocation chuẩn: take out a loan / pay off a loan.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (378, 'out of stock', 'phrase', '/aʊt əv stɒk/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (378, 1, 'hết hàng', 'Mua sắm online', 'The shoes I wanted were out of stock in my size.', 'temporarily out of stock');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (378, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (378, 'ANTONYM', 'available', 'Cụm hay gặp trong email mua sắm Reading Part 1.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (379, 'second-hand', 'adjective', '/ˌsek.əndˈhænd/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (379, 1, 'đã qua sử dụng, đồ cũ', 'Mua sắm tiết kiệm', 'Buying second-hand furniture saves money and reduces waste.', 'second-hand shop, second-hand books');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (379, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (379, 'SYNONYM', 'used', 'Xuất hiện trong Listening Part 2 & Writing Part 3.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (380, 'subsidy', 'noun', '/ˈsʌb.sɪ.di/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (380, 1, 'khoản trợ cấp, hỗ trợ tài chính', 'Chính sách, xã hội', 'Government subsidies could help families buy greener products.', 'financial subsidy, provide subsidies');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (380, 8);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (380, 'SYNONYM', 'financial support', 'Từ B2 xuất hiện trong Reading Part 3 (Bài 3.4).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (381, 'charity', 'noun', '/ˈtʃær.ə.ti/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (381, 1, 'tổ chức / hoạt động từ thiện', 'Cộng đồng', 'Our university raised money for a local children''s charity.', 'raise money for charity, charity event');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (381, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (381, 'SYNONYM', 'non-profit', 'Collocation: donate to / raise money for charity.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (382, 'citizen', 'noun', '/ˈsɪt.ɪ.zən/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (382, 1, 'công dân', 'Xã hội', 'Every citizen has a responsibility to keep the city clean.', 'local citizen, senior citizen');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (382, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (382, 'SYNONYM', 'resident', 'Senior citizen = người cao tuổi (cách nói lịch sự).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (383, 'campaign', 'noun', '/kæmˈpeɪn/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (383, 1, 'chiến dịch (tuyên truyền, cộng đồng)', 'Xã hội, sức khỏe', 'The city launched a campaign to encourage people to cycle.', 'launch a campaign, awareness campaign');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (383, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (383, 'SYNONYM', 'initiative', 'Collocation chuẩn: launch a campaign.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (384, 'equality', 'noun', '/iˈkwɒl.ə.ti/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (384, 1, 'sự bình đẳng', 'Xã hội', 'Free university education can promote greater equality of opportunity.', 'equal opportunity, promote equality');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (384, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (384, 'ANTONYM', 'inequality', 'Từ B2 tốt cho Speaking Part 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (385, 'tradition', 'noun', '/trəˈdɪʃ.ən/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (385, 1, 'truyền thống', 'Văn hóa', 'Making banh chung together is a cherished family tradition at Tet.', 'local tradition, preserve traditions');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (385, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (385, 'SYNONYM', 'custom', 'Collocation: preserve / keep a tradition alive.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (386, 'poverty', 'noun', '/ˈpɒv.ə.ti/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (386, 1, 'sự nghèo đói', 'Xã hội', 'Access to quality education is key to reducing poverty.', 'reduce poverty, live in poverty');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (386, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (386, 'ANTONYM', 'wealth', 'Danh từ không đếm được.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (387, 'unemployment', 'noun', '/ˌʌn.ɪmˈplɔɪ.mənt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (387, 1, 'tình trạng thất nghiệp', 'Kinh tế, xã hội', 'New training programmes aim to lower youth unemployment.', 'unemployment rate, tackle unemployment');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (387, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (387, 'SYNONYM', 'joblessness', 'Đi với tính từ high / low.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (388, 'inconvenience', 'noun', '/ˌɪn.kənˈviː.ni.əns/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (388, 1, 'sự bất tiện', 'Dịch vụ, email trang trọng', 'We apologise for any inconvenience caused by the schedule change.', 'cause inconvenience, apologise for any inconvenience');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (388, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (388, 'SYNONYM', 'trouble', 'Cụm chuẩn trong Writing Part 4 (Email trang trọng).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (389, 'unaffordable', 'adjective', '/ˌʌn.əˈfɔː.də.bəl/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (389, 1, 'quá đắt, không đủ khả năng chi trả', 'Đời sống, chính sách', 'An entrance fee would make the park unaffordable for many students.', 'become unaffordable');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (389, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (389, 'ANTONYM', 'affordable', 'Từ B2 rất hiệu quả cho Writing Part 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (390, 'compromise', 'noun', '/ˈkɒm.prə.maɪz/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (390, 1, 'sự thỏa hiệp, giải pháp dung hòa', 'Thương lượng, email', 'I would like to suggest a compromise that benefits both sides.', 'reach a compromise, suggest a compromise');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (390, 9);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (390, 'SYNONYM', 'middle ground', 'Từ ăn điểm cao trong Writing Part 4 khi đề xuất giải pháp.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (391, 'cuisine', 'noun', '/kwɪˈziːn/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (391, 1, 'ẩm thực (của một vùng/quốc gia)', 'Du lịch, ẩm thực', 'Vietnamese cuisine is famous for its fresh herbs and balanced flavours.', 'local cuisine, traditional cuisine');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (391, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (391, 'SYNONYM', 'cooking style', 'Không dùng ''food'' lặp lại — thay bằng local cuisine.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (392, 'takeaway', 'noun', '/ˈteɪk.ə.weɪ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (392, 1, 'đồ ăn mua mang về', 'Ẩm thực (Anh-Anh)', 'When we are too tired to cook, we occasionally order a takeaway.', 'order a takeaway, takeaway meal');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (392, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (392, 'SYNONYM', 'takeout', 'Anh-Anh dùng takeaway; Anh-Mỹ dùng takeout.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (393, 'appetite', 'noun', '/ˈæp.ə.taɪt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (393, 1, 'cảm giác ngon miệng, thèm ăn', 'Sức khỏe, ăn uống', 'A long walk in the fresh air always gives me a good appetite.', 'lose your appetite, spoil your appetite');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (393, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (393, 'SYNONYM', 'hunger', 'Collocation: have a good appetite / lose one''s appetite.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (394, 'flavour', 'noun', '/ˈfleɪ.vər/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (394, 1, 'hương vị', 'Ẩm thực', 'Simmering the broth for hours gives pho its rich flavour.', 'rich flavour, natural flavour');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (394, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (394, 'SYNONYM', 'taste', 'Anh-Anh viết flavour; Anh-Mỹ viết flavor.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (395, 'organic', 'adjective', '/ɔːˈɡæn.ɪk/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (395, 1, 'hữu cơ (không hóa chất)', 'Thực phẩm, môi trường', 'Organic vegetables are healthier, though they often cost more.', 'organic food, organic farming');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (395, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (395, 'SYNONYM', 'natural', 'Hay xuất hiện trong Reading/Writing về thực phẩm.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (396, 'leftovers', 'noun', '/ˈleftˌəʊ.vəz/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (396, 1, 'thức ăn thừa (để ăn bữa sau)', 'Ẩm thực, tiết kiệm', 'We packed the leftovers for lunch to avoid wasting food.', 'eat leftovers, store leftovers');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (396, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (396, 'SYNONYM', 'remaining food', 'Luôn dùng ở dạng số nhiều.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (397, 'starving', 'adjective', '/ˈstɑː.vɪŋ/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (397, 1, 'rất đói, đói cồn cào', 'Giao tiếp hàng ngày', 'I skipped breakfast today, so by noon I was absolutely starving.', 'be starving, feel starving');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (397, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (397, 'SYNONYM', 'very hungry', 'Tính từ cực đoan — dùng với absolutely, không dùng ''very starving''.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (398, 'bland', 'adjective', '/blænd/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (398, 1, 'nhạt nhẽo, thiếu gia vị', 'Mô tả món ăn', 'Without herbs or spices, the soup tasted rather bland.', 'taste bland, bland diet');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (398, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (398, 'ANTONYM', 'spicy', 'Đối lập với tasty / flavourful / spicy.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (399, 'from scratch', 'phrase', '/frəm skrætʃ/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (399, 1, 'tự làm từ đầu (nguyên liệu tươi)', 'Nấu ăn', 'My grandmother always cooks traditional meals from scratch.', 'cook from scratch, bake from scratch');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (399, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (399, 'SYNONYM', 'from fresh ingredients', 'Cụm rất tự nhiên cho Speaking Part 1 chủ đề Cooking.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (400, 'vegetarian', 'noun', '/ˌvedʒ.ɪˈteə.ri.ən/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (400, 1, 'người ăn chay / món chay', 'Chế độ ăn', 'More young people are choosing vegetarian meals twice a week.', 'vegetarian diet, vegetarian option');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (400, 10);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (400, 'SYNONYM', 'plant-based', 'Vừa là danh từ vừa là tính từ.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (401, 'relative', 'noun', '/ˈrel.ə.tɪv/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (401, 1, 'họ hàng, người thân', 'Gia đình', 'During Tet, we visit our relatives and exchange good wishes.', 'close relative, visit relatives');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (401, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (401, 'SYNONYM', 'family member', 'Khác với ''relation'' (mối quan hệ).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (402, 'generation', 'noun', '/ˌdʒen.əˈreɪ.ʃən/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (402, 1, 'thế hệ', 'Gia đình, xã hội', 'Older and younger generations often have different views on technology.', 'generation gap, younger generation');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (402, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (402, 'SYNONYM', 'age group', 'Collocation: generation gap (khoảng cách thế hệ).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (403, 'get on with', 'verb', '/ɡet ɒn wɪð/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (403, 1, 'hòa hợp, thân thiết với ai', 'Quan hệ xã hội', 'I get on really well with most of my colleagues.', 'get on well with');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (403, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (403, 'ANTONYM', 'fall out with', 'Cụm động từ cực phổ biến trong Aptis.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (404, 'look up to', 'verb', '/lʊk ʌp tuː/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (404, 1, 'kính trọng, ngưỡng mộ', 'Thần tượng, gia đình', 'I have always looked up to my high school English teacher.', 'look up to a role model');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (404, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (404, 'SYNONYM', 'admire', 'Rất hợp cho Speaking Part 4 chủ đề Role Models.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (405, 'bring up', 'verb', '/brɪŋ ʌp/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (405, 1, 'nuôi dạy (con cái)', 'Gia đình', 'She was brought up by her grandparents in a small village.', 'bring up children');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (405, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (405, 'SYNONYM', 'raise', 'Phân biệt: grow up (tự lớn lên) vs bring up (nuôi dạy).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (406, 'grateful', 'adjective', '/ˈɡreɪt.fəl/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (406, 1, 'biết ơn', 'Cảm xúc, email trang trọng', 'I would be grateful if you could reconsider this decision.', 'be grateful for, would be grateful if');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (406, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (406, 'SYNONYM', 'thankful', 'Cụm vàng kết thư Writing Part 4!');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (407, 'furious', 'adjective', '/ˈfjʊə.ri.əs/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (407, 1, 'rất tức giận, phẫn nộ', 'Cảm xúc', 'Commuters were furious when the direct bus route was cancelled.', 'be furious about, furious reaction');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (407, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (407, 'SYNONYM', 'very angry', 'Paraphrase quan trọng trong Reading.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (408, 'stubborn', 'adjective', '/ˈstʌb.ən/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (408, 1, 'bướng bỉnh, cứng đầu', 'Tính cách', 'He is quite stubborn and rarely admits when he is wrong.', 'stubborn attitude');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (408, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (408, 'SYNONYM', 'obstinate', 'Hay xuất hiện trong bài Vocabulary ghép tính từ.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (409, 'patient', 'adjective', '/ˈpeɪ.ʃənt/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (409, 1, 'kiên nhẫn', 'Tính cách', 'A good teacher needs to be patient with beginners.', 'be patient with, stay patient');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (409, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (409, 'ANTONYM', 'impatient', 'Lưu ý nghĩa danh từ: bệnh nhân (a patient).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (410, 'embarrassed', 'adjective', '/ɪmˈbær.əst/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (410, 1, 'xấu hổ, ngượng ngùng', 'Cảm xúc', 'I felt slightly embarrassed when I forgot her name.', 'feel embarrassed about');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (410, 11);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (410, 'SYNONYM', 'awkward', 'Phân biệt: embarrassed (cảm giác của người) vs embarrassing (tính chất sự việc).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (411, 'tenant', 'noun', '/ˈten.ənt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (411, 1, 'người thuê nhà', 'Thuê nhà', 'The landlord asked the tenants to keep the hallway clean.', 'long-term tenant');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (411, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (411, 'ANTONYM', 'landlord', 'Cặp đối lập chuẩn với landlord (chủ nhà).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (412, 'furniture', 'noun', '/ˈfɜː.nɪ.tʃər/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (412, 1, 'đồ nội thất (không đếm được)', 'Nhà ở', 'We bought a few pieces of second-hand furniture for our new flat.', 'a piece of furniture, wooden furniture');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (412, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (412, 'SYNONYM', 'furnishings', 'Bẫy kinh điển Aptis: không có ''furnitures'' hay ''a furniture''.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (413, 'peaceful', 'adjective', '/ˈpiːs.fəl/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (413, 1, 'yên bình, thanh tĩnh', 'Nơi ở, môi trường', 'Living in the countryside is much more peaceful than downtown.', 'peaceful neighbourhood, peaceful atmosphere');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (413, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (413, 'ANTONYM', 'noisy', 'Rất hay dùng trong Speaking Part 3 & Part 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (414, 'resident', 'noun', '/ˈrez.ɪ.dənt/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (414, 1, 'cư dân sinh sống tại khu vực', 'Đô thị, cộng đồng', 'Local residents welcomed the plan to build a new playground.', 'local residents, elderly residents');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (414, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (414, 'SYNONYM', 'inhabitant', 'Từ rất hay xuất hiện trong Listening Part 4 & Writing Part 4.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (415, 'rural', 'adjective', '/ˈrʊə.rəl/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (415, 1, 'thuộc nông thôn', 'Đô thị vs Nông thôn', 'Better internet access can attract young people back to rural areas.', 'rural area, rural life');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (415, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (415, 'ANTONYM', 'urban', 'Cặp đối lập chuẩn B2 với urban.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (416, 'urban', 'adjective', '/ˈɜː.bən/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (416, 1, 'thuộc đô thị, thành thị', 'Đô thị vs Nông thôn', 'Urban areas offer more job opportunities but higher living costs.', 'urban life, urban development');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (416, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (416, 'ANTONYM', 'rural', 'Rất hữu ích cho Speaking Part 4 (City vs Countryside).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (417, 'mortgage', 'noun', '/ˈmɔː.ɡɪdʒ/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (417, 1, 'khoản vay thế chấp mua nhà', 'Nhà ở, tài chính', 'Many young couples save for years before applying for a mortgage.', 'pay a mortgage, apply for a mortgage');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (417, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (417, 'SYNONYM', 'home loan', 'Chữ ''t'' là âm câm (/ˈmɔː.ɡɪdʒ/).');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (418, 'move in', 'verb', '/muːv ɪn/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (418, 1, 'chuyển vào ở (nhà mới)', 'Nhà ở', 'We are decorating the living room before we move in next Friday.', 'move into a flat');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (418, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (418, 'ANTONYM', 'move out', 'Cụm động từ cơ bản về nhà ở.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (419, 'downtown', 'noun', '/ˌdaʊnˈtaʊn/', 'B1', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (419, 1, 'khu trung tâm thành phố', 'Đô thị', 'Rents downtown are usually much higher than in the suburbs.', 'live downtown, downtown area');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (419, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (419, 'SYNONYM', 'city centre', 'Anh-Mỹ dùng downtown; Anh-Anh dùng city centre.');

INSERT INTO vocabulary_entries (id, headword, part_of_speech, ipa, estimated_level, status, source_note) VALUES (420, 'utility bill', 'noun', '/juːˈtɪl.ə.ti bɪl/', 'B2', 'PUBLISHED', 'Curated from Aptis 12-Topic & Reading B1-B2 Docs');
INSERT INTO word_senses (vocabulary_id, sense_order, meaning_vi, context_note, example_en, collocations) VALUES (420, 1, 'hóa đơn điện, nước, gas', 'Chi phí sinh hoạt', 'Sharing a flat helps students split the rent and utility bills.', 'pay utility bills, monthly bills');
INSERT INTO vocabulary_topic (vocabulary_id, topic_id) VALUES (420, 12);
INSERT INTO word_relations (vocabulary_id, relation_type, related_word, caution_note) VALUES (420, 'SYNONYM', 'household bills', 'Từ thực tế cho Writing/Speaking về sống tự lập.');

ALTER TABLE vocabulary_entries ALTER COLUMN id RESTART WITH 471;
