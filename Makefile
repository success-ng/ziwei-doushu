# Build the runtime image on the server in a temp directory, then delete that
# directory. /opt/ntkong/ziwei-doushu keeps the image compose file, .env.local,
# and data/ — not the source tree.

HOST       ?= oracle
REMOTE_DIR ?= /opt/ntkong/ziwei-doushu
BUILD_DIR  ?= /tmp/ziwei-doushu-build
SITE       ?= https://ziwei.ntkong.com
IMAGE      ?= ziwei-doushu:latest

RSYNC_EXCLUDES := \
	--exclude node_modules \
	--exclude .next \
	--exclude .git \
	--exclude research \
	--exclude /data \
	--exclude .env \
	--exclude '.env.*'

.DEFAULT_GOAL := help

.PHONY: help dev build start typecheck test deploy status

help:
	@echo "Local"
	@echo "  make dev         Next.js dev server"
	@echo "  make build       next build on this machine"
	@echo "  make start       next start"
	@echo "  make typecheck   tsc --noEmit"
	@echo "  make test        regression tests"
	@echo ""
	@echo "Server ($(HOST))"
	@echo "  make deploy      build $(IMAGE) in $(BUILD_DIR), delete that dir,"
	@echo "                   leave only compose, .env.local, and data/ in $(REMOTE_DIR)"
	@echo "  make status      homepage and /chart HTTP status"

dev:
	npm run dev

build:
	npm run build

start:
	npm run start

typecheck:
	npm run typecheck

test:
	npm test

deploy:
	ssh $(HOST) 'rm -rf $(BUILD_DIR)'
	rsync -az $(RSYNC_EXCLUDES) ./ $(HOST):$(BUILD_DIR)/
	ssh $(HOST) 'docker build -t $(IMAGE) $(BUILD_DIR) && rm -rf $(BUILD_DIR)'
	scp docker-compose.yaml $(HOST):$(REMOTE_DIR)/docker-compose.yaml
	ssh $(HOST) 'cd $(REMOTE_DIR) && find . -mindepth 1 -maxdepth 1 ! -name data ! -name .env.local ! -name docker-compose.yaml -exec rm -rf {} + && docker compose up -d --force-recreate --no-build && docker image prune -f'
	$(MAKE) status

status:
	@ok=0; \
	for i in 1 2 3 4 5 6; do \
		h=$$(curl -s -o /dev/null -w '%{http_code}' --max-time 20 $(SITE)/ || echo 000); \
		c=$$(curl -s -o /dev/null -w '%{http_code}' --max-time 20 $(SITE)/chart || echo 000); \
		echo "try $$i  home $$h  chart $$c"; \
		if [ "$$h" = 200 ] && [ "$$c" = 200 ]; then ok=1; break; fi; \
		sleep 3; \
	done; \
	test "$$ok" = 1
