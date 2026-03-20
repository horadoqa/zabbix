# Makefile - Menu para Docker Compose

COMPOSE=docker compose -f zabbix-docker/docker-compose.yml

.PHONY: menu up down restart build logs ps clean

menu:
	@clear
	@echo "==============================="
	@echo " Docker Compose - Menu"
	@echo "==============================="
	@echo "1) Subir containers (up)"
	@echo "2) Derrubar containers (down)"
	@echo "3) Reiniciar containers"
	@echo "4) Build dos containers"
	@echo "5) Logs"
	@echo "6) Status (ps)"
	@echo "7) Limpeza geral (down + volumes)"
	@echo "0) Sair"
	@echo "==============================="
	@read -p "Escolha uma opção: " opt; \
	case $$opt in \
		1) make up ;; \
		2) make down ;; \
		3) make restart ;; \
		4) make build ;; \
		5) make logs ;; \
		6) make ps ;; \
		7) make clean ;; \
		0) exit 0 ;; \
		*) echo "Opção inválida"; sleep 2; make menu ;; \
	esac

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down -v

restart:
	$(COMPOSE) down
	$(COMPOSE) up -d

build:
	$(COMPOSE) build

logs:
	$(COMPOSE) logs -f

ps:
	$(COMPOSE) ps

clean:
	$(COMPOSE) down -v --remove-orphans
