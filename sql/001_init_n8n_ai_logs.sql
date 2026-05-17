-- 001_init_n8n_ai_logs.sql
-- Run with a superuser or a role with permission to create users/databases.

DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'n8n_user') THEN
    CREATE ROLE n8n_user LOGIN PASSWORD 'change-me-strong-password';
  END IF;
END
$$;

DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_database WHERE datname = 'n8n') THEN
    CREATE DATABASE n8n OWNER n8n_user;
  END IF;
END
$$;

-- Connect to the n8n database before running the statements below if your SQL client does not support multi-db scripts.

-- Optional: keep n8n objects isolated in dedicated schema
CREATE SCHEMA IF NOT EXISTS n8n AUTHORIZATION n8n_user;

-- For sample workflow logs
CREATE TABLE IF NOT EXISTS n8n.ai_logs (
  id BIGSERIAL PRIMARY KEY,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  input_prompt TEXT NOT NULL,
  model TEXT NOT NULL,
  output_text TEXT NOT NULL
);

GRANT USAGE ON SCHEMA n8n TO n8n_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA n8n TO n8n_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA n8n TO n8n_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA n8n
  GRANT ALL PRIVILEGES ON TABLES TO n8n_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA n8n
  GRANT ALL PRIVILEGES ON SEQUENCES TO n8n_user;
