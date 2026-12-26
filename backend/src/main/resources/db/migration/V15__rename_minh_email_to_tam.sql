-- V15: Update learner 2 email from minh@aptisstudy.local to tam@aptisstudy.local
UPDATE users
SET email = 'tam@aptisstudy.local',
    full_name = 'Tâm',
    updated_at = CURRENT_TIMESTAMP
WHERE LOWER(email) = 'minh@aptisstudy.local'
  AND NOT EXISTS (SELECT 1 FROM users WHERE LOWER(email) = 'tam@aptisstudy.local');
