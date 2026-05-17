<<<<<<< HEAD
﻿# n8n + DeepSeek + PostgreSQL (Windows local -> Ubuntu server)

## 1) Quick start on Windows

1. Install Docker Desktop.
2. Copy environment template:
   ```powershell
   Copy-Item .env.example .env
   ```
3. Edit `.env` and update:
   - PostgreSQL connection (`DB_POSTGRESDB_*`)
   - `N8N_ENCRYPTION_KEY`
   - `DEEPSEEK_API_KEY`
   - `N8N_BASIC_AUTH_PASSWORD`
4. If needed, run DB bootstrap SQL:
   - `sql/001_init_n8n_ai_logs.sql`
5. Start n8n:
   ```powershell
   docker compose up -d
   ```
6. Open http://localhost:5678 and login with basic auth from `.env`.

## 2) PostgreSQL recommendation

Because you already use PostgreSQL for another project, keep n8n isolated:

- Dedicated DB/user (`n8n` / `n8n_user`)
- Dedicated schema (`n8n`)

Set these in `.env`:

- `DB_POSTGRESDB_DATABASE=n8n`
- `DB_POSTGRESDB_SCHEMA=n8n`

## 3) Import sample workflow

- File: `workflows/deepseek-postgres-sample.json`
- In n8n UI: `Workflows` -> `Import from file`
- Create credentials:
  - `Postgres` credential (same values as `.env`)
  - For DeepSeek request, set header:
    - `Authorization: Bearer {{$env.DEEPSEEK_API_KEY}}`

## 4) Workflow behavior (sample)

- Trigger: manual
- Prepare prompt
- Call DeepSeek chat completion API
- Parse response text
- Insert audit log into PostgreSQL (`n8n.ai_logs` table)

## 5) Deploy to Ubuntu (same project)

1. Install Docker Engine + Docker Compose plugin.
2. Copy project folder to server.
3. Create real `.env` for server.
4. Set production values:
   - `N8N_PROTOCOL=https`
   - `N8N_HOST=your-domain`
   - `WEBHOOK_URL=https://your-domain/`
   - `N8N_EDITOR_BASE_URL=https://your-domain`
   - `N8N_SECURE_COOKIE=true`
5. Start:
   ```bash
   docker compose up -d
   ```
6. Configure Nginx with `deploy/nginx/n8n.conf` and issue TLS certificate.

## 6) Useful commands

```powershell
# logs
docker compose logs -f n8n

# restart
docker compose restart n8n

# update image
docker compose pull && docker compose up -d
```

## 7) Extra files added

- DB bootstrap SQL: `sql/001_init_n8n_ai_logs.sql`
- Nginx config template: `deploy/nginx/n8n.conf`
- Ubuntu startup helper: `deploy/start-n8n.sh`
- Ubuntu checklist: `docs/ubuntu-deploy-checklist.md`
=======
# n8n
n8n
>>>>>>> f84207610b7406763ae207c3e212a985b75ac61e
