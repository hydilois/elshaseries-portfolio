#!/bin/bash
set -euo pipefail

LOG_FILE="/var/log/init-script.log"
exec > >(tee -a "$LOG_FILE") 2>&1
echo "=== Début de l'initialisation — $(date) ==="

# ─── 1. Mise à jour système ──────────────────────────────────────────────────

apt-get update && apt-get upgrade -y

# ─── 2. Installation de Docker + Docker Compose ─────────────────────────────

curl -fsSL https://get.docker.com | sh
systemctl enable docker
systemctl start docker

# Ajouter l'utilisateur ubuntu au groupe docker
usermod -aG docker ubuntu

# ─── 3. Installation de Nginx (reverse proxy) ───────────────────────────────

apt-get install -y nginx
systemctl enable nginx

# ─── 4. Clone du repo ───────────────────────────────────────────────────────

APP_DIR="/home/ubuntu/app"
git clone ${github_repo_url} "$APP_DIR"
chown -R ubuntu:ubuntu "$APP_DIR"

# ─── 5. Création du Dockerfile (si absent) ──────────────────────────────────

if [ ! -f "$APP_DIR/Dockerfile" ]; then
  cat > "$APP_DIR/Dockerfile" << 'DOCKERFILE'
FROM node:20-alpine AS base

# --- Dependencies ---
FROM base AS deps
WORKDIR /app
COPY package.json package-lock.json* yarn.lock* pnpm-lock.yaml* ./
RUN \
  if [ -f yarn.lock ]; then yarn install --frozen-lockfile; \
  elif [ -f pnpm-lock.yaml ]; then corepack enable pnpm && pnpm install --frozen-lockfile; \
  elif [ -f package-lock.json ]; then npm ci; \
  else npm install; \
  fi

# --- Build ---
FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN \
  if [ -f yarn.lock ]; then yarn build; \
  elif [ -f pnpm-lock.yaml ]; then corepack enable pnpm && pnpm build; \
  else npm run build; \
  fi

# --- Production ---
FROM base AS runner
WORKDIR /app
ENV NODE_ENV=production
RUN addgroup --system --gid 1001 nodejs && adduser --system --uid 1001 nextjs

COPY --from=builder /app/public ./public
COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static

USER nextjs
EXPOSE 3000
ENV PORT=3000
ENV HOSTNAME="0.0.0.0"
CMD ["node", "server.js"]
DOCKERFILE
  chown ubuntu:ubuntu "$APP_DIR/Dockerfile"
fi

# ─── 6. Création du docker-compose.yml ──────────────────────────────────────

cat > "$APP_DIR/docker-compose.yml" << COMPOSE
services:
  nextjs:
    build: .
    container_name: nextjs-app
    restart: unless-stopped
    ports:
      - "127.0.0.1:${app_port}:3000"
    environment:
      - NODE_ENV=production
    healthcheck:
      test: ["CMD", "wget", "-q", "--spider", "http://localhost:3000"]
      interval: 30s
      timeout: 10s
      retries: 3
COMPOSE
chown ubuntu:ubuntu "$APP_DIR/docker-compose.yml"

# ─── 7. Configuration Nginx (reverse proxy) ─────────────────────────────────

DOMAIN="${domain_name}"
if [ -z "$DOMAIN" ]; then
  DOMAIN="_"
fi

cat > /etc/nginx/sites-available/nextjs << NGINX
server {
    listen 80;
    server_name $DOMAIN;

    location / {
        proxy_pass http://127.0.0.1:${app_port};
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
        proxy_cache_bypass \$http_upgrade;
    }
}
NGINX

ln -sf /etc/nginx/sites-available/nextjs /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default
nginx -t && systemctl reload nginx

# ─── 8. Build et lancement de l'app ─────────────────────────────────────────

cd "$APP_DIR"
docker compose up -d --build

# ─── 9. Script de redéploiement (pour les futures mises à jour) ─────────────

cat > /home/ubuntu/redeploy.sh << 'REDEPLOY'
#!/bin/bash
set -euo pipefail
cd /home/ubuntu/app
git pull
docker compose up -d --build
echo "✓ Redéploiement terminé — $(date)"
REDEPLOY
chmod +x /home/ubuntu/redeploy.sh
chown ubuntu:ubuntu /home/ubuntu/redeploy.sh

# ─── 10. SSL avec Certbot (si un domaine est configuré) ─────────────────────

if [ "${domain_name}" != "" ]; then
  apt-get install -y certbot python3-certbot-nginx
  certbot --nginx -d ${domain_name} --non-interactive --agree-tos --email admin@${domain_name} || true
fi

echo "=== Initialisation terminée — $(date) ==="
echo "App accessible sur le port 80"
