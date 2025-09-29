-- Tạo bảng topic
CREATE TABLE IF NOT EXISTS vocab_topics (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  level VARCHAR(16) NOT NULL DEFAULT 'Beginner',
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Tạo bảng vocabulary
CREATE TABLE IF NOT EXISTS vocabulary (
  id SERIAL PRIMARY KEY,
  topic_id INT NOT NULL REFERENCES vocab_topics(id) ON DELETE CASCADE,
  word TEXT NOT NULL,
  meaning TEXT NOT NULL,
  example TEXT,
  part_of_speech VARCHAR(32),
  phonetic TEXT,
  image_url TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);
