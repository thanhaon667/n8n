# Ubuntu deployment checklist (n8n + external PostgreSQL)

## A. Server bootstrap

```bash
sudo apt update
sudo apt install -y ca-certificates curl gnupg

# Install Docker
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo $VERSION_CODENAME) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
```

Log out / log in after `usermod`.

## B. Copy project

- Copy `automation-n8n/` to server (scp/rsync/git clone).
- In server folder, create `.env` from `.env.example` and fill real values.

## C. Production .env values

- `N8N_PROTOCOL=https`
- `N8N_HOST=<your-domain>`
- `WEBHOOK_URL=https://<your-domain>/`
- `N8N_EDITOR_BASE_URL=https://<your-domain>`
- `N8N_SECURE_COOKIE=true`
- Strong `N8N_ENCRYPTION_KEY`
- Strong `N8N_BASIC_AUTH_PASSWORD`

## D. Start service

```bash
docker compose up -d
docker compose logs -f n8n
```

## E. Reverse proxy + SSL

- Use Nginx or Caddy in front of port 5678.
- TLS by Let's Encrypt.
- Open firewall ports 80/443 only.

## F. Hardening

- Restrict PostgreSQL inbound to server IP only.
- Set backup for PostgreSQL and `/home/node/.n8n` volume.
- Keep image updated monthly:
  ```bash
  docker compose pull && docker compose up -d
  ```
