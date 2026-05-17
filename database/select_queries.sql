SELECT * FROM users;

-- =========================================================
-- SHOW DAILY MOOD HISTORY
-- =========================================================

SELECT
mood,
stress_level,
sleep_hours,
energy_level,
record_date

FROM daily_mood_records

WHERE user_id = 1

ORDER BY record_date DESC;

-- =========================================================
-- SHOW USER HABITS
-- =========================================================

SELECT
habit_name,
description,
target_days

FROM habits

WHERE user_id = 1;

-- =========================================================
-- SHOW COMPLETED HABITS
-- =========================================================

SELECT
h.habit_name,
ht.completed_date,
ht.status

FROM habits h

JOIN habit_tracker ht
ON h.habit_id = ht.habit_id

WHERE h.user_id = 1;

-- =========================================================
-- SHOW REMINDERS
-- =========================================================

SELECT * FROM reminders
WHERE user_id = 1;

-- =========================================================
-- SHOW JOURNAL ENTRIES
-- =========================================================

SELECT * FROM journals
WHERE user_id = 1;

-- =========================================================
-- SHOW NOTIFICATIONS
-- =========================================================

SELECT * FROM notifications
WHERE user_id = 1;

-- =========================================================
-- SHOW ACHIEVEMENTS
-- =========================================================

SELECT * FROM achievements
WHERE user_id = 1;