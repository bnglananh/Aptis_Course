-- =============================================================================
-- V7: Convert all literal '\n' escape sequences seeded in V2 into real newlines
-- Compatible with both PostgreSQL 16 and H2 (standard_conforming_strings = on).
-- =============================================================================

UPDATE lessons
SET summary = REPLACE(summary, '\n', CHR(10)),
    strategy_notes = REPLACE(strategy_notes, '\n', CHR(10)),
    common_mistakes = REPLACE(common_mistakes, '\n', CHR(10))
WHERE POSITION('\n' IN COALESCE(summary, '')) > 0
   OR POSITION('\n' IN COALESCE(strategy_notes, '')) > 0
   OR POSITION('\n' IN COALESCE(common_mistakes, '')) > 0;

UPDATE lesson_sections
SET content_vi = REPLACE(content_vi, '\n', CHR(10)),
    example_en = REPLACE(example_en, '\n', CHR(10))
WHERE POSITION('\n' IN COALESCE(content_vi, '')) > 0
   OR POSITION('\n' IN COALESCE(example_en, '')) > 0;

UPDATE template_versions
SET structure_vi = REPLACE(structure_vi, '\n', CHR(10)),
    fill_in_frames_en = REPLACE(fill_in_frames_en, '\n', CHR(10)),
    sample_en = REPLACE(sample_en, '\n', CHR(10)),
    mistakes_to_avoid_vi = REPLACE(mistakes_to_avoid_vi, '\n', CHR(10)),
    personalization_tip_vi = REPLACE(personalization_tip_vi, '\n', CHR(10))
WHERE POSITION('\n' IN COALESCE(structure_vi, '')) > 0
   OR POSITION('\n' IN COALESCE(fill_in_frames_en, '')) > 0
   OR POSITION('\n' IN COALESCE(sample_en, '')) > 0
   OR POSITION('\n' IN COALESCE(mistakes_to_avoid_vi, '')) > 0
   OR POSITION('\n' IN COALESCE(personalization_tip_vi, '')) > 0;

UPDATE question_groups
SET passage_text = REPLACE(passage_text, '\n', CHR(10)),
    audio_transcript = REPLACE(audio_transcript, '\n', CHR(10))
WHERE POSITION('\n' IN COALESCE(passage_text, '')) > 0
   OR POSITION('\n' IN COALESCE(audio_transcript, '')) > 0;

UPDATE questions
SET prompt = REPLACE(prompt, '\n', CHR(10))
WHERE POSITION('\n' IN COALESCE(prompt, '')) > 0;

UPDATE explanations
SET explanation_vi = REPLACE(explanation_vi, '\n', CHR(10)),
    distractor_notes_vi = REPLACE(distractor_notes_vi, '\n', CHR(10))
WHERE POSITION('\n' IN COALESCE(explanation_vi, '')) > 0
   OR POSITION('\n' IN COALESCE(distractor_notes_vi, '')) > 0;

UPDATE exams
SET description = REPLACE(description, '\n', CHR(10))
WHERE POSITION('\n' IN COALESCE(description, '')) > 0;
