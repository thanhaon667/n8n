# Move Project To New Machine (Docker + GitHub + VS Code)

## 1) Push from old machine

```powershell
cd D:\MSW\N8n\automation-n8n
git init
git add .
git commit -m "init n8n docker project"
git branch -M main
git remote add origin <YOUR_GITHUB_REPO_URL>
git push -u origin main
```

## 2) Clone on new machine

```powershell
git clone <YOUR_GITHUB_REPO_URL>
cd automation-n8n
```

## 3) Prepare environment

```powershell
Copy-Item .env.example .env
```

Edit `.env` and fill real values:

- `DB_POSTGRESDB_HOST`
- `DB_POSTGRESDB_PORT`
- `DB_POSTGRESDB_DATABASE`
- `DB_POSTGRESDB_USER`
- `DB_POSTGRESDB_PASSWORD`
- `DB_POSTGRESDB_SCHEMA`
- `N8N_ENCRYPTION_KEY`
- `N8N_BASIC_AUTH_PASSWORD`
- `DEEPSEEK_API_KEY`

## 4) Run with Docker

```powershell
docker compose up -d
docker compose logs -f n8n
```

Open `http://localhost:5678`.

## 5) PostgreSQL notes

- If PostgreSQL is on another machine/server, set `DB_POSTGRESDB_HOST` to that IP/domain.
- Open firewall for `5432` only for trusted source IPs.
- Keep SSL enabled if your DB endpoint requires it.
