# Magento 2 Docker — common tasks.
# Usage: make up | make install | make cli c="cache:flush"

include .env
export

DC := docker compose
PHP := $(DC) exec -T php
MAGENTO := $(PHP) bin/magento

.DEFAULT_GOAL := help

.PHONY: help
help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2}'

.PHONY: build
build: ## Build the PHP image
	$(DC) build --build-arg UID=$(shell id -u) --build-arg GID=$(shell id -g)

.PHONY: up
up: ## Start the stack
	$(DC) up -d

.PHONY: down
down: ## Stop the stack
	$(DC) down

.PHONY: shell
shell: ## Open a shell in the PHP container
	$(DC) exec php bash

.PHONY: composer
composer: ## Run composer (args via c=...)
	$(PHP) composer $(c)

.PHONY: cli
cli: ## Run bin/magento (args via c=...)
	$(MAGENTO) $(c)

.PHONY: install
install: ## Run the Magento setup:install
	./bin/setup.sh

.PHONY: cache-flush
cache-flush: ## Flush all caches
	$(MAGENTO) cache:flush

.PHONY: reindex
reindex: ## Reindex everything
	$(MAGENTO) indexer:reindex

.PHONY: di-compile
di-compile: ## Compile dependency injection
	$(MAGENTO) setup:di:compile

.PHONY: deploy-mode-dev
deploy-mode-dev: ## Switch to developer mode
	$(MAGENTO) deploy:mode:set developer

.PHONY: logs
logs: ## Tail container logs
	$(DC) logs -f
