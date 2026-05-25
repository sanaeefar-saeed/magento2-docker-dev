#!/usr/bin/env bash
#
# Installs Magento inside the running PHP container.
# Assumes Magento source already lives in ./src (composer create-project).
#
set -euo pipefail

# Load env
set -a; source .env; set +a

echo "==> Running setup:install ..."
docker compose exec -T php bin/magento setup:install \
  --base-url="${MAGENTO_BASE_URL}" \
  --db-host=mysql \
  --db-name="${DB_NAME}" \
  --db-user="${DB_USER}" \
  --db-password="${DB_PASSWORD}" \
  --admin-firstname=Saeed \
  --admin-lastname=Sanaeefar \
  --admin-email="${MAGENTO_ADMIN_EMAIL}" \
  --admin-user="${MAGENTO_ADMIN_USER}" \
  --admin-password="${MAGENTO_ADMIN_PASSWORD}" \
  --language=en_US \
  --currency=USD \
  --timezone=Europe/Berlin \
  --use-rewrites=1 \
  --search-engine=elasticsearch7 \
  --elasticsearch-host=elasticsearch \
  --elasticsearch-port=9200 \
  --cache-backend=redis \
  --cache-backend-redis-server=redis \
  --session-save=redis \
  --session-save-redis-host=redis

echo "==> Switching to developer mode ..."
docker compose exec -T php bin/magento deploy:mode:set developer

echo "==> Done. Storefront: ${MAGENTO_BASE_URL}  Admin: ${MAGENTO_BASE_URL}admin"
