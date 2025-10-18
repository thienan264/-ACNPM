-- ==============================================
-- 🧱 CORE EXTENSION SCHEMA (Tuần 4)
-- Bổ sung các bảng cho Listening / Writing / Result / Test
-- ==============================================

-- Index cho bảng users (tăng tốc login / truy vấn)
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);

-- =======================
-- 🔤 Vocabulary Results
-- =======================
CREATE TABLE IF NOT EXISTS vocab_results (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  topic_id INT NOT NULL REFERENCES vocab_topics(id) ON DELETE CASCADE,
  score INT NOT NULL,
  attempted_at TIMESTAMP NOT NULL DEFAULT NOW(),
  detail_json JSONB
);

-- =======================
-- 🎧 Listening Exercises
-- =======================
CREATE TABLE IF NOT EXISTS listening_exercises (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  level VARCHAR(16) NOT NULL,
  audio_url TEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS listening_questions (
  id SERIAL PRIMARY KEY,
  exercise_id INT NOT NULL REFERENCES listening_exercises(id) ON DELETE CASCADE,
  question_text TEXT NOT NULL,
  options_json JSONB NOT NULL DEFAULT '[]',
  answer TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS listening_results (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  exercise_id INT NOT NULL REFERENCES listening_exercises(id) ON DELETE CASCADE,
  score INT NOT NULL,
  attempted_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- =======================
-- ✍️ Writing Exercises
-- =======================
CREATE TABLE IF NOT EXISTS writing_exercises (
  id SERIAL PRIMARY KEY,
  level VARCHAR(16) NOT NULL,
  prompt TEXT NOT NULL,
  sample_answer TEXT,
  keywords_json JSONB NOT NULL DEFAULT '[]',
  min_words INT NOT NULL DEFAULT 50
);

CREATE TABLE IF NOT EXISTS writing_results (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  exercise_id INT NOT NULL REFERENCES writing_exercises(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  score INT NOT NULL,
  feedback_json JSONB,
  submitted_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- =======================
-- 🧪 Optional Test System
-- =======================
CREATE TABLE IF NOT EXISTS tests (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS test_questions (
  id SERIAL PRIMARY KEY,
  test_id INT NOT NULL REFERENCES tests(id) ON DELETE CASCADE,
  skill VARCHAR(16) NOT NULL,
  question_text TEXT NOT NULL,
  options_json JSONB NOT NULL DEFAULT '[]',
  answer TEXT NOT NULL,
  weight INT NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS test_results (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  test_id INT NOT NULL REFERENCES tests(id) ON DELETE CASCADE,
  score INT NOT NULL,
  attempted_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- =======================
-- 📊 Indexes (tối ưu truy vấn)
-- =======================
CREATE INDEX IF NOT EXISTS idx_vocab_by_topic ON vocabulary(topic_id);
CREATE INDEX IF NOT EXISTS idx_vocab_results_user ON vocab_results(user_id);
CREATE INDEX IF NOT EXISTS idx_listening_q_ex ON listening_questions(exercise_id);
CREATE INDEX IF NOT EXISTS idx_writing_results_user ON writing_results(user_id);
