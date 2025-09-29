-- users
CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role VARCHAR(16) NOT NULL DEFAULT 'learner',
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- seed admin
INSERT INTO users(email,password_hash,role)
VALUES ('admin@example.com','changeme','admin');
