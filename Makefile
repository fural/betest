# Project variables
CONTAINER_NAME=pb_client1
APP_BIN=/pb/app

# Default target
help:
	@echo "Available targets:"
	@echo "  make build          - Build docker image"
	@echo "  make up             - Start container"
	@echo "  make logs           - Tail logs"
	@echo "  make setup-superuser- Create initial superuser"
	@echo "  make migrate        - Run migrations"
	@echo "  make reset          - Stop & delete container + data"

build:
	docker compose build

up:
	docker compose up -d

up-fresh:
	docker compose -f docker-compose.yml -f docker-compose.fresh.yml up -d

logs:
	docker logs -f $(CONTAINER_NAME)

setup-su:
	docker exec -it $(CONTAINER_NAME) $(APP_BIN) superuser upsert gontek@proton.me 1234567890

setup-local-su:
	go run . superuser upsert gontek@proton.me 1234567890

migrate:
	docker exec -it $(CONTAINER_NAME) $(APP_BIN) migrate up

reset:
	docker compose down -v
