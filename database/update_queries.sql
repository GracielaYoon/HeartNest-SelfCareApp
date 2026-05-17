UPDATE daily_mood_records

SET
mood = 'Relaxed',
stress_level = 2,
energy_level = 9

WHERE record_id = 1;

-- =========================================================
-- UPDATE REMINDER STATUS
-- =========================================================

UPDATE reminders

SET status = 'Completed'

WHERE reminder_id = 1;