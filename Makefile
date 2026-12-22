# temuruang: api/ (.NET) + web/ (Vite + React)
# api  -> http://localhost:5000  (api/appsettings.Development.json)
# web  -> http://localhost:3000  (web/vite.config.ts)

WEB_ENV := web/.env

# Override when 5432 is taken by a local postgres: make dev DB_PORT=55432
DB_PORT ?= 5432
export DB_PORT
export ConnectionStrings__default = Host=localhost;Port=$(DB_PORT);Database=temuruang;Username=postgres;Password=postgres

.PHONY: help setup dev dev-api dev-web db-up db-down migrate build

help:
	@echo "make setup    - install deps and create $(WEB_ENV)"
	@echo "make dev      - start postgres, api and web together (Ctrl-C stops all)"
	@echo "make dev-api  - run only the api with dotnet watch"
	@echo "make dev-web  - run only the web dev server"
	@echo "make db-up    - start the dev postgres container"
	@echo "make db-down  - stop the dev postgres container"
	@echo "make migrate  - apply EF Core migrations"
	@echo "make build    - build api and web"

setup:
	@[ -f $(WEB_ENV) ] || sed 's|^VITE_API_URL=.*|VITE_API_URL=http://localhost:5000|' $(WEB_ENV).example > $(WEB_ENV)
	cd web && bun install
	cd api && dotnet restore

db-up:
	docker compose -f compose.dev.yml up -d --wait

db-down:
	docker compose -f compose.dev.yml down

dev: db-up
	@trap 'trap - INT TERM; kill 0' INT TERM; \
	$(MAKE) dev-api & \
	$(MAKE) dev-web & \
	wait

dev-api:
	$(MAKE) -C api dev

dev-web:
	cd web && bun run dev

migrate:
	$(MAKE) -C api migrate

build:
	$(MAKE) -C api build
	cd web && bun run build
