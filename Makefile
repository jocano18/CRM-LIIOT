.PHONY: db dev-backend dev-frontend migrate test lint

db:
	docker compose up -d db
dev-backend:
	cd backend && uv run uvicorn app.main:app --reload
dev-frontend:
	cd frontend && pnpm dev
migrate:
	cd backend && uv run alembic upgrade head
test:
	cd backend && uv run pytest
lint:
	cd backend && uv run ruff check . && uv run pyright
	cd frontend && pnpm lint && pnpm build