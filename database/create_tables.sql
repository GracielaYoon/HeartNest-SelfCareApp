CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    gender VARCHAR(20),
    birth_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================================
-- DAILY MOOD RECORDS TABLE
-- Stores daily wellness and emotional tracking
-- =========================================================

CREATE TABLE daily_mood_records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    mood VARCHAR(50),
    stress_level INT CHECK (stress_level BETWEEN 1 AND 10),
    sleep_hours DECIMAL(4,2),
    energy_level INT CHECK (energy_level BETWEEN 1 AND 10),
    notes TEXT,
    record_date DATE,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);

-- =========================================================
-- HABITS TABLE
-- Stores user habits
-- =========================================================

CREATE TABLE habits (
    habit_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    habit_name VARCHAR(100),
    description TEXT,
    target_days INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);

-- =========================================================
-- HABIT TRACKER TABLE
-- Tracks daily habit completion
-- =========================================================

CREATE TABLE habit_tracker (
    tracker_id INT PRIMARY KEY AUTO_INCREMENT,
    habit_id INT,
    completed_date DATE,
    status VARCHAR(20),

    FOREIGN KEY (habit_id)
    REFERENCES habits(habit_id)
    ON DELETE CASCADE
);

-- =========================================================
-- REMINDERS TABLE
-- Stores reminder notifications
-- =========================================================

CREATE TABLE reminders (
    reminder_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    title VARCHAR(100),
    reminder_text TEXT,
    reminder_time DATETIME,
    status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);

-- =========================================================
-- JOURNALS TABLE
-- Stores user journal and diary entries
-- =========================================================

CREATE TABLE journals (
    journal_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    title VARCHAR(100),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);

-- =========================================================
-- NOTIFICATIONS TABLE
-- Stores motivational and system notifications
-- =========================================================

CREATE TABLE notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    message TEXT,
    notification_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_read BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);

-- =========================================================
-- ACHIEVEMENTS TABLE
-- Stores rewards, badges, and streak achievements
-- =========================================================

CREATE TABLE achievements (
    achievement_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    achievement_name VARCHAR(100),
    description TEXT,
    earned_date DATE,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);