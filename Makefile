.PHONY: build run stop logs clean help

help:
	@echo "Available commands:"
	@echo "  make build       - Build Docker image"
	@echo "  make run         - Start Docker container with docker-compose"
	@echo "  make stop        - Stop Docker container"
	@echo "  make logs        - View container logs"
	@echo "  make clean       - Remove container and image"
	@echo "  make dev         - Run with air for live reload"

build:
	docker build -t mikrotik-api:latest .

run:
	docker-compose up -d

stop:
	docker-compose down

logs:
	docker-compose logs -f

clean:
	docker-compose down -v
	docker rmi mikrotik-api:latest || true

dev:
	air
