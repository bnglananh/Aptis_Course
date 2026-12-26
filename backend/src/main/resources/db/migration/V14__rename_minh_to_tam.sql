-- V14: Rename demo learner minh@aptisstudy.local display name to Tâm
UPDATE users
SET full_name = 'Tâm', updated_at = CURRENT_TIMESTAMP
WHERE LOWER(email) = 'minh@aptisstudy.local';
