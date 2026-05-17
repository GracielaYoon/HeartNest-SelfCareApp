SELECT COUNT(*) AS total_habits

FROM habits

WHERE user_id = 1;

-- =========================================================
-- CALCULATE AVERAGE STRESS LEVEL
-- =========================================================

SELECT AVG(stress_level) AS average_stress

FROM daily_mood_records

WHERE user_id = 1;

-- =========================================================
-- COUNT COMPLETED HABIT DAYS
-- =========================================================

SELECT COUNT(*) AS completed_days

FROM habit_tracker

WHERE status = 'Completed';

-- =========================================================
-- SHOW USER WELLNESS SUMMARY
-- =========================================================

SELECT
u.full_name,
d.mood,
d.stress_level,
d.energy_level,
h.habit_name

FROM users u

JOIN daily_mood_records d
ON u.user_id = d.user_id

JOIN habits h
ON u.user_id = h.user_id

WHERE u.user_id = 1;