CREATE TABLE IF NOT EXISTS todos (
    id serial PRIMARY KEY,
    title varchar(255) NOT NULL,
    completed boolean DEFAULT FALSE,
    created_at timestamptz DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz DEFAULT CURRENT_TIMESTAMP
);

