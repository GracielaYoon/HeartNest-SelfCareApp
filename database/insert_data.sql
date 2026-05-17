INSERT INTO users
(full_name, email, password, gender, birth_date)

VALUES
('Yoon Yati Lwin', 'yoon@gmail.com', '12345', 'Female', '2003-10-24'),

('Emma Johnson', 'emma@gmail.com', 'emma123', 'Female', '2001-07-15'),

('Daniel Kim', 'daniel@gmail.com', 'daniel123', 'Male', '2000-03-12'),

('Sophia Lee', 'sophia@gmail.com', 'sophia123', 'Female', '2002-11-09'),

('Michael Brown', 'michael@gmail.com', 'mike123', 'Male', '1999-05-20');

-- =========================================================
-- INSERT DAILY MOOD RECORDS
-- =========================================================

INSERT INTO daily_mood_records
(user_id, mood, stress_level, sleep_hours,
energy_level, notes, record_date)

VALUES

(1, 'Happy', 3, 7.5, 8,
'Finished my university assignment successfully.',
'2026-05-10'),

(1, 'Relaxed', 2, 8.0, 9,
'Enjoyed meditation and journaling today.',
'2026-05-11'),

(2, 'Anxious', 7, 5.5, 4,
'Feeling stressed about upcoming exams.',
'2026-05-10'),

(2, 'Motivated', 4, 7.0, 8,
'Completed workout and healthy meal prep.',
'2026-05-11'),

(3, 'Tired', 6, 4.5, 5,
'Worked overtime today.',
'2026-05-09'),

(3, 'Calm', 3, 7.0, 7,
'Went for an evening walk.',
'2026-05-10'),

(4, 'Excited', 2, 8.5, 10,
'Started learning UI/UX design.',
'2026-05-08'),

(4, 'Focused', 3, 7.5, 9,
'Completed coding practice successfully.',
'2026-05-09'),

(5, 'Sad', 8, 5.0, 3,
'Feeling emotionally overwhelmed.',
'2026-05-08'),

(5, 'Hopeful', 4, 7.5, 7,
'Talked with friends and felt better.',
'2026-05-09');

-- =========================================================
-- INSERT HABITS
-- =========================================================

INSERT INTO habits
(user_id, habit_name, description, target_days)

VALUES

(1, 'Drink Water',
'Drink at least 8 glasses of water daily.',
30),

(1, 'Meditation',
'Practice mindfulness meditation for 10 minutes.',
21),

(2, 'Morning Exercise',
'Complete 30-minute morning workout.',
60),

(2, 'Read Books',
'Read self-development books every night.',
40),

(3, 'Sleep Early',
'Go to sleep before 11 PM.',
15),

(3, 'Healthy Eating',
'Avoid junk food and eat healthy meals.',
45),

(4, 'Daily Coding',
'Practice programming for at least 1 hour.',
90),

(4, 'Positive Journaling',
'Write positive thoughts every day.',
30),

(5, 'Walking',
'Walk 5000 steps daily.',
50),

(5, 'Gratitude Practice',
'Write 3 gratitude notes every evening.',
20);

-- =========================================================
-- INSERT HABIT TRACKER DATA
-- =========================================================

INSERT INTO habit_tracker
(habit_id, completed_date, status)

VALUES

(1, '2026-05-10', 'Completed'),
(1, '2026-05-11', 'Completed'),

(2, '2026-05-10', 'Completed'),
(2, '2026-05-11', 'Missed'),

(3, '2026-05-10', 'Completed'),
(3, '2026-05-11', 'Completed'),

(4, '2026-05-10', 'Completed'),
(4, '2026-05-11', 'Completed'),

(5, '2026-05-09', 'Missed'),
(5, '2026-05-10', 'Completed'),

(6, '2026-05-09', 'Completed'),
(6, '2026-05-10', 'Completed'),

(7, '2026-05-08', 'Completed'),
(7, '2026-05-09', 'Completed'),

(8, '2026-05-08', 'Completed'),
(8, '2026-05-09', 'Completed'),

(9, '2026-05-08', 'Missed'),
(9, '2026-05-09', 'Completed'),

(10, '2026-05-08', 'Completed'),
(10, '2026-05-09', 'Completed');

-- =========================================================
-- INSERT REMINDERS
-- =========================================================

INSERT INTO reminders
(user_id, title, reminder_text, reminder_time)

VALUES

(1,
'Morning Meditation',
'Take 10 minutes to meditate and relax.',
'2026-05-17 07:00:00'),

(1,
'Drink Water',
'Stay hydrated throughout the day.',
'2026-05-17 09:00:00'),

(2,
'Workout Session',
'Time for your morning exercise.',
'2026-05-17 06:30:00'),

(3,
'Sleep Reminder',
'Prepare to sleep before 11 PM.',
'2026-05-17 22:00:00'),

(4,
'Coding Practice',
'Complete your Java programming practice.',
'2026-05-17 18:00:00'),

(5,
'Gratitude Journal',
'Write down 3 positive moments today.',
'2026-05-17 20:00:00');

-- =========================================================
-- INSERT JOURNAL ENTRIES
-- =========================================================

INSERT INTO journals
(user_id, title, content)

VALUES

(1,
'Peaceful Morning',
'Today I felt emotionally balanced after meditation.'),

(1,
'Study Progress',
'I completed my SQL practice and felt proud.'),

(2,
'Stress Management',
'I learned breathing exercises to reduce anxiety.'),

(3,
'Long Work Day',
'Feeling tired but grateful for small achievements.'),

(4,
'Learning Journey',
'I designed my first UI screen today and enjoyed it.'),

(5,
'Hopeful Thoughts',
'I am slowly improving my mental wellness journey.');

-- =========================================================
-- INSERT NOTIFICATIONS
-- =========================================================

INSERT INTO notifications
(user_id, message)

VALUES

(1,
'Congratulations! You completed your wellness check today.'),

(1,
'You maintained a 5-day meditation streak.'),

(2,
'Reminder: Don’t forget your morning workout.'),

(3,
'Your stress level improved this week. Keep going!'),

(4,
'New achievement unlocked: Coding Consistency.'),

(5,
'Daily gratitude practice completed successfully.');

-- =========================================================
-- INSERT ACHIEVEMENTS
-- =========================================================

INSERT INTO achievements
(user_id, achievement_name, description, earned_date)

VALUES

(1,
'7-Day Meditation Streak',
'Completed meditation habit for 7 consecutive days.',
'2026-05-11'),

(1,
'Healthy Lifestyle Badge',
'Maintained hydration and sleep goals.',
'2026-05-11'),

(2,
'Fitness Starter',
'Completed 10 workout sessions.',
'2026-05-10'),

(3,
'Sleep Improvement',
'Improved sleeping schedule consistency.',
'2026-05-10'),

(4,
'Coding Master',
'Practiced coding continuously for 30 days.',
'2026-05-09'),

(4,
'Creative Mind',
'Designed 5 UI/UX project screens.',
'2026-05-09'),

(5,
'Positive Thinker',
'Completed gratitude journaling for 14 days.',
'2026-05-09');

-- =========================================================
-- END OF SAMPLE INSERT DATA
-- =========================================================

-- =========================================================
-- INSERT NOTIFICATION
-- =========================================================

INSERT INTO notifications
(user_id, message)

VALUES
(1,
'You completed your wellness check today!');

-- =========================================================
-- INSERT ACHIEVEMENT
-- =========================================================

INSERT INTO achievements
(user_id, achievement_name, description, earned_date)

VALUES
(1,
'7-Day Streak',
'Completed habits for 7 consecutive days',
CURDATE());