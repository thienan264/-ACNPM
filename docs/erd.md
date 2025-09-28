TUAN 2: Thiet ke 2 so do ERD.

users

id SERIAL PK
email TEXT UNIQUE NOT NULL
password_hash TEXT NOT NULL
role VARCHAR(16) NOT NULL DEFAULT 'learner' — (learner | admin)
created_at TIMESTAMP NOT NULL DEFAULT NOW()

refresh_tokens

id SERIAL PK
user_id INT FK users(id)
token TEXT UNIQUE
expires_at TIMESTAMP
