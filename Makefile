COMPOSE ?= docker compose
SERVICE ?= app

.PHONY: help build up down logs test

help:
	@printf "%s\n" \
		"Targets:" \
		"  make build   Build the Docker image" \
		"  make up      Start the mini app with Docker Compose" \
		"  make down    Stop the containers" \
		"  make logs    Follow application logs" \
		"  make test    Run tests in Docker"

build:
	$(COMPOSE) build $(SERVICE)

up:
	$(COMPOSE) up --build $(SERVICE)

down:
	$(COMPOSE) down --remove-orphans

logs:
	$(COMPOSE) logs -f $(SERVICE)

test:
	$(COMPOSE) run --rm $(SERVICE) npm test
