# Magento 2 Docker Dev Environment

A clean, batteries-included **Docker Compose** environment for local
**Magento 2 / Adobe Commerce** development — PHP-FPM, Nginx, MariaDB,
Elasticsearch and Redis, driven by a friendly `Makefile`.

> Author: **Saeed Sanaeefar** — Senior Magento & Headless Commerce Engineer

## What it demonstrates

- **Production-shaped local stack**: the same service topology Magento expects
  in production (FPM + Nginx upstream, ES for catalog search, Redis for cache &
  sessions), so "works on my machine" actually means something.
- **Custom PHP image** with the full Magento extension set (bcmath, gd, intl,
  soap, xsl, zip, opcache, redis) and Composer baked in.
- **Host-matched UID/GID** to avoid the classic `var/` permission headaches.
- **Opinionated `php.ini` & Nginx** tuned to Magento's documented requirements.
- **Make targets** that wrap the verbose `docker compose exec` commands.
- **Configurable** via `.env` (PHP version, ports, credentials).

## Services

| Service | Image | Purpose |
|---|---|---|
| php | custom (php-fpm 8.2) | Application runtime |
| nginx | nginx:1.27-alpine | Web server (Magento upstream config) |
| mysql | mariadb:10.6 | Database |
| elasticsearch | elasticsearch:7.17 | Catalog search |
| redis | redis:7-alpine | Cache + sessions |

## Quick start

```bash
cp .env.example .env

# 1. Build & start
make build
make up

# 2. Put Magento source in ./src (community edition example)
make composer c="create-project --repository-url=https://repo.magento.com/ \
  magento/project-community-edition=2.4.7 ."

# 3. Install Magento
make install

# Storefront → http://localhost:8080
# Admin      → http://localhost:8080/admin
```

## Everyday commands

```bash
make cli c="cache:flush"        # any bin/magento command
make cli c="indexer:reindex"
make composer c="require vendor/module"
make shell                      # bash inside the PHP container
make di-compile
make logs
make down
```

Run `make help` to see all targets.

## License
MIT © Saeed Sanaeefar
