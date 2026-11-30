# ================================
# 🏠 My Homelab Makefile
# ================================

# Docker Compose with env file
DOCKER_COMPOSE = docker compose --env-file .env

# Phony targets sorted alphabetically
.PHONY: help network
.PHONY: start-all stop-all update-all logs-all
.PHONY: start-actual-budget stop-actual-budget update-actual-budget logs-actual-budget
.PHONY: start-adguard-home stop-adguard-home update-adguard-home logs-adguard-home
.PHONY: start-affine stop-affine update-affine logs-affine
.PHONY: start-authentik stop-authentik update-authentik logs-authentik
.PHONY: start-bazarr stop-bazarr update-bazarr logs-bazarr
.PHONY: start-beszel stop-beszel update-beszel logs-beszel
.PHONY: start-bento-pdf stop-bento-pdf update-bento-pdf logs-bento-pdf
.PHONY: start-blesta stop-blesta update-blesta logs-blesta
.PHONY: start-bugsink stop-bugsink update-bugsink logs-bugsink
.PHONY: start-changedetection stop-changedetection update-changedetection logs-changedetection
.PHONY: start-docuseal stop-docuseal update-docuseal logs-docuseal
.PHONY: start-erpnext stop-erpnext update-erpnext logs-erpnext
.PHONY: start-excalidraw stop-excalidraw update-excalidraw logs-excalidraw
.PHONY: start-flaresolverr stop-flaresolverr update-flaresolverr logs-flaresolverr
.PHONY: start-grafana stop-grafana update-grafana logs-grafana
.PHONY: start-homebox stop-homebox update-homebox logs-homebox
.PHONY: start-homepage stop-homepage update-homepage logs-homepage
.PHONY: start-immich stop-immich update-immich logs-immich
.PHONY: start-influxdb stop-influxdb update-influxdb logs-influxdb
.PHONY: start-it-tools stop-it-tools update-it-tools logs-it-tools
.PHONY: start-jellyfin stop-jellyfin update-jellyfin logs-jellyfin
.PHONY: start-lanjut stop-lanjut update-lanjut logs-lanjut
.PHONY: start-listmonk stop-listmonk update-listmonk logs-listmonk
.PHONY: start-mariadb stop-mariadb update-mariadb logs-mariadb
.PHONY: start-meilisearch stop-meilisearch update-meilisearch logs-meilisearch
.PHONY: start-mikrotik stop-mikrotik update-mikrotik logs-mikrotik
.PHONY: start-mongodb stop-mongodb update-mongodb logs-mongodb
.PHONY: start-n8n stop-n8n update-n8n logs-n8n
.PHONY: start-navidrome stop-navidrome update-navidrome logs-navidrome
.PHONY: start-netdata stop-netdata update-netdata logs-netdata
.PHONY: start-nextcloud stop-nextcloud update-nextcloud logs-nextcloud
.PHONY: start-onlyoffice stop-onlyoffice update-onlyoffice logs-onlyoffice
.PHONY: start-ollama stop-ollama update-ollama logs-ollama
.PHONY: start-open-webui stop-open-webui update-open-webui logs-open-webui
.PHONY: start-openspeedtest stop-openspeedtest update-openspeedtest logs-openspeedtest
.PHONY: start-openwrt stop-openwrt update-openwrt logs-openwrt
.PHONY: start-portainer stop-portainer update-portainer logs-portainer
.PHONY: start-postgres stop-postgres update-postgres logs-postgres
.PHONY: start-prowlarr stop-prowlarr update-prowlarr logs-prowlarr
.PHONY: start-qbittorrent stop-qbittorrent update-qbittorrent logs-qbittorrent
.PHONY: start-radarr stop-radarr update-radarr logs-radarr
.PHONY: start-redis stop-redis update-redis logs-redis
.PHONY: start-rustfs stop-rustfs update-rustfs logs-rustfs
.PHONY: start-ryot stop-ryot update-ryot logs-ryot
.PHONY: start-serpbear stop-serpbear update-serpbear logs-serpbear
.PHONY: start-smokeping stop-smokeping update-smokeping logs-smokeping
.PHONY: start-socks5 stop-socks5 update-socks5 logs-socks5
.PHONY: start-sonarr stop-sonarr update-sonarr logs-sonarr
.PHONY: start-stirling-pdf stop-stirling-pdf update-stirling-pdf logs-stirling-pdf
.PHONY: start-traefik stop-traefik update-traefik logs-traefik
.PHONY: start-trek stop-trek update-trek logs-trek
.PHONY: start-uptime-kuma stop-uptime-kuma update-uptime-kuma logs-uptime-kuma
.PHONY: start-vaultwarden stop-vaultwarden update-vaultwarden logs-vaultwarden
.PHONY: start-wallos stop-wallos update-wallos logs-wallos
.PHONY: start-wealthfolio stop-wealthfolio update-wealthfolio logs-wealthfolio
.PHONY: start-webcheck stop-webcheck update-webcheck logs-webcheck
.PHONY: start-wordpress stop-wordpress update-wordpress logs-wordpress

# Default target
help:
	@echo "================================"
	@echo "🏠 My Homelab Commands"
	@echo "================================"
	@echo ""
	@echo "Setup:"
	@echo "  make network          - Create homelab network"
	@echo ""
	@echo "All Services:"
	@echo "  make start-all        - Start all services"
	@echo "  make stop-all         - Stop all services"
	@echo "  make update-all       - Update all services"
	@echo ""
	@echo "Individual Services:"
	@echo "  make start-<service>  - Start a service"
	@echo "  make stop-<service>   - Stop a service"
	@echo "  make update-<service> - Update a service"
	@echo "  make logs-<service>   - View service logs"
	@echo ""
	@echo "Available services (A-Z):"
	@echo "  actual-budget, adguard-home, affine, authentik, bazarr, bento-pdf, beszel, blesta, bugsink,"
	@echo "  changedetection, docuseal, erpnext, excalidraw, flaresolverr, grafana, homebox, homepage,"
	@echo "  immich, influxdb, it-tools, jellyfin, lanjut, listmonk,"
	@echo "  mariadb, meilisearch, mikrotik, mongodb, n8n, navidrome, netdata, nextcloud, ollama, onlyoffice,"
	@echo "  open-webui, openspeedtest, openwrt, portainer, postgres, prowlarr, qbittorrent, radarr,"
	@echo "  serpbear, smokeping, socks5, sonarr, stirling-pdf, traefik, trek, uptime-kuma, vaultwarden,"
	@echo "  wallos, wealthfolio, webcheck, wordpress"
	@echo ""
	@echo "Examples:"
	@echo "  make start-mariadb"
	@echo "  make logs-portainer"
	@echo "  make update-all"

# ================================
# Setup
# ================================
network:
	docker network create homelab || true

# ================================
# All Services (Sorted A-Z)
# ================================
start-all: network
	@echo "Starting all services..."
	$(DOCKER_COMPOSE) -f docker/traefik/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/actual-budget/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/adguard-home/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/affine/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/authentik/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/bazarr/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/beszel/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/bento-pdf/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/blesta/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/bugsink/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/changedetection/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/docuseal/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/erpnext/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/excalidraw/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/flaresolverr/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/grafana/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/homebox/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/homepage/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/immich/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/influxdb/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/it-tools/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/jellyfin/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/lanjut/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/listmonk/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/mariadb/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/meilisearch/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/mikrotik/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/mongodb/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/n8n/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/navidrome/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/netdata/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/nextcloud/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/ollama/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/onlyoffice/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/open-webui/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/openspeedtest/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/openwrt/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/portainer/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/postgres/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/prowlarr/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/qbittorrent/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/radarr/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/redis/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/rustfs/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/ryot/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/serpbear/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/smokeping/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/socks5/docker-compose.yaml up -d
	$(DOCKER_COMPOSE) -f docker/sonarr/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/stirling-pdf/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/trek/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/uptime-kuma/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/vaultwarden/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/wallos/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/wealthfolio/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/webcheck/docker-compose.yml up -d
	$(DOCKER_COMPOSE) -f docker/wordpress/docker-compose.yml up -d
	@echo "✅ All services started!"

stop-all:
	@echo "Stopping all services..."
	$(DOCKER_COMPOSE) -f docker/actual-budget/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/adguard-home/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/affine/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/authentik/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/bazarr/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/beszel/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/bento-pdf/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/blesta/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/bugsink/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/changedetection/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/docuseal/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/erpnext/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/excalidraw/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/flaresolverr/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/grafana/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/homebox/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/homepage/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/immich/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/influxdb/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/it-tools/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/jellyfin/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/lanjut/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/listmonk/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/mariadb/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/meilisearch/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/mikrotik/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/mongodb/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/n8n/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/navidrome/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/netdata/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/nextcloud/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/ollama/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/onlyoffice/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/open-webui/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/openspeedtest/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/openwrt/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/portainer/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/postgres/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/prowlarr/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/qbittorrent/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/radarr/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/redis/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/rustfs/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/ryot/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/serpbear/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/smokeping/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/socks5/docker-compose.yaml down
	$(DOCKER_COMPOSE) -f docker/sonarr/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/stirling-pdf/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/trek/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/uptime-kuma/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/vaultwarden/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/wallos/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/wealthfolio/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/webcheck/docker-compose.yml down
	$(DOCKER_COMPOSE) -f docker/wordpress/docker-compose.yml down
	@echo "✅ All services stopped!"

update-all: network
	@echo "Updating running services only..."
	@for compose_file in docker/*/docker-compose.yml docker/*/docker-compose.yaml; do \
		if [ -f "$$compose_file" ]; then \
			if docker compose --env-file .env -f "$$compose_file" ps -q 2>/dev/null | grep -q .; then \
				echo "Updating $$compose_file..."; \
				if [ "$$compose_file" = docker/lanjut/docker-compose.yml ]; then \
					docker compose --env-file .env -f "$$compose_file" build --pull || exit $$?; \
					docker compose --env-file .env -f "$$compose_file" up -d || exit $$?; \
					continue; \
				fi; \
				docker compose --env-file .env -f "$$compose_file" pull; \
				docker compose --env-file .env -f "$$compose_file" up -d; \
			fi; \
		fi; \
	done
	@echo "✅ Running services updated!"

logs-all:
	@echo "Use 'make logs-<service>' for individual service logs"

# ================================
# Actual Budget
# ================================
start-actual-budget: network
	$(DOCKER_COMPOSE) -f docker/actual-budget/docker-compose.yml up -d

stop-actual-budget:
	$(DOCKER_COMPOSE) -f docker/actual-budget/docker-compose.yml down

update-actual-budget: network
	$(DOCKER_COMPOSE) -f docker/actual-budget/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/actual-budget/docker-compose.yml up -d

logs-actual-budget:
	$(DOCKER_COMPOSE) -f docker/actual-budget/docker-compose.yml logs -f

# ================================
# AdGuard Home
# ================================
start-adguard-home: network
	$(DOCKER_COMPOSE) -f docker/adguard-home/docker-compose.yml up -d

stop-adguard-home:
	$(DOCKER_COMPOSE) -f docker/adguard-home/docker-compose.yml down

update-adguard-home: network
	$(DOCKER_COMPOSE) -f docker/adguard-home/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/adguard-home/docker-compose.yml up -d

logs-adguard-home:
	$(DOCKER_COMPOSE) -f docker/adguard-home/docker-compose.yml logs -f

# ================================
# AFFiNE
# ================================
start-affine: network
	$(DOCKER_COMPOSE) -f docker/affine/docker-compose.yml up -d

stop-affine:
	$(DOCKER_COMPOSE) -f docker/affine/docker-compose.yml down

update-affine: network
	$(DOCKER_COMPOSE) -f docker/affine/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/affine/docker-compose.yml up -d

logs-affine:
	$(DOCKER_COMPOSE) -f docker/affine/docker-compose.yml logs -f

# ================================
# Authentik
# ================================
start-authentik: network
	$(DOCKER_COMPOSE) -f docker/authentik/docker-compose.yml up -d

stop-authentik:
	$(DOCKER_COMPOSE) -f docker/authentik/docker-compose.yml down

update-authentik: network
	$(DOCKER_COMPOSE) -f docker/authentik/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/authentik/docker-compose.yml up -d

logs-authentik:
	$(DOCKER_COMPOSE) -f docker/authentik/docker-compose.yml logs -f

# ================================
# Beszel
# ================================
start-beszel: network
	$(DOCKER_COMPOSE) -f docker/beszel/docker-compose.yml up -d

stop-beszel:
	$(DOCKER_COMPOSE) -f docker/beszel/docker-compose.yml down

update-beszel: network
	$(DOCKER_COMPOSE) -f docker/beszel/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/beszel/docker-compose.yml up -d

logs-beszel:
	$(DOCKER_COMPOSE) -f docker/beszel/docker-compose.yml logs -f

# ================================
# Bazarr
# ================================
start-bazarr: network
	$(DOCKER_COMPOSE) -f docker/bazarr/docker-compose.yml up -d

stop-bazarr:
	$(DOCKER_COMPOSE) -f docker/bazarr/docker-compose.yml down

update-bazarr: network
	$(DOCKER_COMPOSE) -f docker/bazarr/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/bazarr/docker-compose.yml up -d

logs-bazarr:
	$(DOCKER_COMPOSE) -f docker/bazarr/docker-compose.yml logs -f

# ================================
# Bento PDF
# ================================
start-bento-pdf: network
	$(DOCKER_COMPOSE) -f docker/bento-pdf/docker-compose.yml up -d

stop-bento-pdf:
	$(DOCKER_COMPOSE) -f docker/bento-pdf/docker-compose.yml down

update-bento-pdf: network
	$(DOCKER_COMPOSE) -f docker/bento-pdf/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/bento-pdf/docker-compose.yml up -d

logs-bento-pdf:
	$(DOCKER_COMPOSE) -f docker/bento-pdf/docker-compose.yml logs -f

# ================================
# Blesta
# ================================
start-blesta: network
	$(DOCKER_COMPOSE) -f docker/blesta/docker-compose.yml up -d

stop-blesta:
	$(DOCKER_COMPOSE) -f docker/blesta/docker-compose.yml down

update-blesta: network
	$(DOCKER_COMPOSE) -f docker/blesta/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/blesta/docker-compose.yml up -d

logs-blesta:
	$(DOCKER_COMPOSE) -f docker/blesta/docker-compose.yml logs -f

# ================================
# Bugsink
# ================================
start-bugsink: network
	$(DOCKER_COMPOSE) -f docker/bugsink/docker-compose.yml up -d

stop-bugsink:
	$(DOCKER_COMPOSE) -f docker/bugsink/docker-compose.yml down

update-bugsink: network
	$(DOCKER_COMPOSE) -f docker/bugsink/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/bugsink/docker-compose.yml up -d

logs-bugsink:
	$(DOCKER_COMPOSE) -f docker/bugsink/docker-compose.yml logs -f

# ================================
# ChangeDetection
# ================================
start-changedetection: network
	$(DOCKER_COMPOSE) -f docker/changedetection/docker-compose.yml up -d

stop-changedetection:
	$(DOCKER_COMPOSE) -f docker/changedetection/docker-compose.yml down

update-changedetection: network
	$(DOCKER_COMPOSE) -f docker/changedetection/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/changedetection/docker-compose.yml up -d

logs-changedetection:
	$(DOCKER_COMPOSE) -f docker/changedetection/docker-compose.yml logs -f

# ================================
# Docuseal
# ================================
start-docuseal: network
	$(DOCKER_COMPOSE) -f docker/docuseal/docker-compose.yml up -d

stop-docuseal:
	$(DOCKER_COMPOSE) -f docker/docuseal/docker-compose.yml down

update-docuseal: network
	$(DOCKER_COMPOSE) -f docker/docuseal/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/docuseal/docker-compose.yml up -d

logs-docuseal:
	$(DOCKER_COMPOSE) -f docker/docuseal/docker-compose.yml logs -f

# ================================
# ERPNext
# ================================
start-erpnext: network
	$(DOCKER_COMPOSE) -f docker/erpnext/docker-compose.yml up -d

stop-erpnext:
	$(DOCKER_COMPOSE) -f docker/erpnext/docker-compose.yml down

update-erpnext: network
	$(DOCKER_COMPOSE) -f docker/erpnext/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/erpnext/docker-compose.yml up -d

logs-erpnext:
	$(DOCKER_COMPOSE) -f docker/erpnext/docker-compose.yml logs -f

# ================================
# Excalidraw
# ================================
start-excalidraw: network
	$(DOCKER_COMPOSE) -f docker/excalidraw/docker-compose.yml up -d

stop-excalidraw:
	$(DOCKER_COMPOSE) -f docker/excalidraw/docker-compose.yml down

update-excalidraw: network
	$(DOCKER_COMPOSE) -f docker/excalidraw/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/excalidraw/docker-compose.yml up -d

logs-excalidraw:
	$(DOCKER_COMPOSE) -f docker/excalidraw/docker-compose.yml logs -f

# ================================
# FlareSolverr
# ================================
start-flaresolverr: network
	$(DOCKER_COMPOSE) -f docker/flaresolverr/docker-compose.yml up -d

stop-flaresolverr:
	$(DOCKER_COMPOSE) -f docker/flaresolverr/docker-compose.yml down

update-flaresolverr: network
	$(DOCKER_COMPOSE) -f docker/flaresolverr/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/flaresolverr/docker-compose.yml up -d

logs-flaresolverr:
	$(DOCKER_COMPOSE) -f docker/flaresolverr/docker-compose.yml logs -f

# ================================
# Grafana
# ================================
start-grafana: network
	$(DOCKER_COMPOSE) -f docker/grafana/docker-compose.yml up -d

stop-grafana:
	$(DOCKER_COMPOSE) -f docker/grafana/docker-compose.yml down

update-grafana: network
	$(DOCKER_COMPOSE) -f docker/grafana/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/grafana/docker-compose.yml up -d

logs-grafana:
	$(DOCKER_COMPOSE) -f docker/grafana/docker-compose.yml logs -f

# ================================
# Homebox
# ================================
start-homebox: network
	$(DOCKER_COMPOSE) -f docker/homebox/docker-compose.yml up -d

stop-homebox:
	$(DOCKER_COMPOSE) -f docker/homebox/docker-compose.yml down

update-homebox: network
	$(DOCKER_COMPOSE) -f docker/homebox/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/homebox/docker-compose.yml up -d

logs-homebox:
	$(DOCKER_COMPOSE) -f docker/homebox/docker-compose.yml logs -f

# ================================
# Homepage
# ================================
start-homepage: network
	@echo "Starting Homepage..."
	@$(DOCKER_COMPOSE) -f docker/homepage/docker-compose.yml up -d
	@echo "Copying config files..."
	@docker cp docker/homepage/config/. homepage:/app/config/
	@echo "Restarting to apply config..."
	@docker restart homepage
	@echo "Homepage started!"

stop-homepage:
	$(DOCKER_COMPOSE) -f docker/homepage/docker-compose.yml down

update-homepage: network
	@echo "Updating Homepage..."
	@$(DOCKER_COMPOSE) -f docker/homepage/docker-compose.yml pull
	@$(DOCKER_COMPOSE) -f docker/homepage/docker-compose.yml up -d
	@echo "Copying config files..."
	@docker cp docker/homepage/config/. homepage:/app/config/
	@echo "Restarting to apply config..."
	@docker restart homepage
	@echo "Homepage updated!"

logs-homepage:
	$(DOCKER_COMPOSE) -f docker/homepage/docker-compose.yml logs -f

# ================================
# Immich
# ================================
start-immich: network
	$(DOCKER_COMPOSE) -f docker/immich/docker-compose.yml up -d

stop-immich:
	$(DOCKER_COMPOSE) -f docker/immich/docker-compose.yml down

update-immich: network
	$(DOCKER_COMPOSE) -f docker/immich/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/immich/docker-compose.yml up -d

logs-immich:
	$(DOCKER_COMPOSE) -f docker/immich/docker-compose.yml logs -f

# ================================
# InfluxDB
# ================================
start-influxdb: network
	$(DOCKER_COMPOSE) -f docker/influxdb/docker-compose.yml up -d

stop-influxdb:
	$(DOCKER_COMPOSE) -f docker/influxdb/docker-compose.yml down

update-influxdb: network
	$(DOCKER_COMPOSE) -f docker/influxdb/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/influxdb/docker-compose.yml up -d

logs-influxdb:
	$(DOCKER_COMPOSE) -f docker/influxdb/docker-compose.yml logs -f

# ================================
# IT Tools
# ================================
start-it-tools: network
	$(DOCKER_COMPOSE) -f docker/it-tools/docker-compose.yml up -d

stop-it-tools:
	$(DOCKER_COMPOSE) -f docker/it-tools/docker-compose.yml down

update-it-tools: network
	$(DOCKER_COMPOSE) -f docker/it-tools/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/it-tools/docker-compose.yml up -d

logs-it-tools:
	$(DOCKER_COMPOSE) -f docker/it-tools/docker-compose.yml logs -f

# ================================
# Jellyfin
# ================================
start-jellyfin: network
	$(DOCKER_COMPOSE) -f docker/jellyfin/docker-compose.yml up -d

stop-jellyfin:
	$(DOCKER_COMPOSE) -f docker/jellyfin/docker-compose.yml down

update-jellyfin: network
	$(DOCKER_COMPOSE) -f docker/jellyfin/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/jellyfin/docker-compose.yml up -d

logs-jellyfin:
	$(DOCKER_COMPOSE) -f docker/jellyfin/docker-compose.yml logs -f

# ================================
# Lanjut
# ================================
start-lanjut: network
	$(DOCKER_COMPOSE) -f docker/lanjut/docker-compose.yml up -d

stop-lanjut:
	$(DOCKER_COMPOSE) -f docker/lanjut/docker-compose.yml down

update-lanjut: network
	$(DOCKER_COMPOSE) -f docker/lanjut/docker-compose.yml build --pull
	$(DOCKER_COMPOSE) -f docker/lanjut/docker-compose.yml up -d

logs-lanjut:
	$(DOCKER_COMPOSE) -f docker/lanjut/docker-compose.yml logs -f

# ================================
# Listmonk
# ================================
start-listmonk: network
	$(DOCKER_COMPOSE) -f docker/listmonk/docker-compose.yml up -d

stop-listmonk:
	$(DOCKER_COMPOSE) -f docker/listmonk/docker-compose.yml down

update-listmonk: network
	$(DOCKER_COMPOSE) -f docker/listmonk/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/listmonk/docker-compose.yml up -d

logs-listmonk:
	$(DOCKER_COMPOSE) -f docker/listmonk/docker-compose.yml logs -f

# ================================
# MariaDB
# ================================
start-mariadb: network
	$(DOCKER_COMPOSE) -f docker/mariadb/docker-compose.yml up -d

stop-mariadb:
	$(DOCKER_COMPOSE) -f docker/mariadb/docker-compose.yml down

update-mariadb: network
	$(DOCKER_COMPOSE) -f docker/mariadb/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/mariadb/docker-compose.yml up -d

logs-mariadb:
	$(DOCKER_COMPOSE) -f docker/mariadb/docker-compose.yml logs -f

# ================================
# Meilisearch
# ================================
start-meilisearch: network
	$(DOCKER_COMPOSE) -f docker/meilisearch/docker-compose.yml up -d

stop-meilisearch:
	$(DOCKER_COMPOSE) -f docker/meilisearch/docker-compose.yml down

update-meilisearch: network
	$(DOCKER_COMPOSE) -f docker/meilisearch/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/meilisearch/docker-compose.yml up -d

logs-meilisearch:
	$(DOCKER_COMPOSE) -f docker/meilisearch/docker-compose.yml logs -f

# ================================
# MikroTik CHR
# ================================
start-mikrotik: network
	$(DOCKER_COMPOSE) -f docker/mikrotik/docker-compose.yml up -d

stop-mikrotik:
	$(DOCKER_COMPOSE) -f docker/mikrotik/docker-compose.yml down

update-mikrotik: network
	$(DOCKER_COMPOSE) -f docker/mikrotik/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/mikrotik/docker-compose.yml up -d

logs-mikrotik:
	$(DOCKER_COMPOSE) -f docker/mikrotik/docker-compose.yml logs -f

# ================================
# MongoDB
# ================================
start-mongodb: network
	$(DOCKER_COMPOSE) -f docker/mongodb/docker-compose.yml up -d

stop-mongodb:
	$(DOCKER_COMPOSE) -f docker/mongodb/docker-compose.yml down

update-mongodb: network
	$(DOCKER_COMPOSE) -f docker/mongodb/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/mongodb/docker-compose.yml up -d

logs-mongodb:
	$(DOCKER_COMPOSE) -f docker/mongodb/docker-compose.yml logs -f

# ================================
# N8N
# ================================
start-n8n: network
	$(DOCKER_COMPOSE) -f docker/n8n/docker-compose.yml up -d

stop-n8n:
	$(DOCKER_COMPOSE) -f docker/n8n/docker-compose.yml down

update-n8n: network
	$(DOCKER_COMPOSE) -f docker/n8n/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/n8n/docker-compose.yml up -d

logs-n8n:
	$(DOCKER_COMPOSE) -f docker/n8n/docker-compose.yml logs -f

# ================================
# Navidrome
# ================================
start-navidrome: network
	$(DOCKER_COMPOSE) -f docker/navidrome/docker-compose.yml up -d

stop-navidrome:
	$(DOCKER_COMPOSE) -f docker/navidrome/docker-compose.yml down

update-navidrome: network
	$(DOCKER_COMPOSE) -f docker/navidrome/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/navidrome/docker-compose.yml up -d

logs-navidrome:
	$(DOCKER_COMPOSE) -f docker/navidrome/docker-compose.yml logs -f

# ================================
# Netdata
# ================================
start-netdata: network
	$(DOCKER_COMPOSE) -f docker/netdata/docker-compose.yml up -d

stop-netdata:
	$(DOCKER_COMPOSE) -f docker/netdata/docker-compose.yml down

update-netdata: network
	$(DOCKER_COMPOSE) -f docker/netdata/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/netdata/docker-compose.yml up -d

logs-netdata:
	$(DOCKER_COMPOSE) -f docker/netdata/docker-compose.yml logs -f

# ================================
# Nextcloud
# ================================
start-nextcloud: network
	$(DOCKER_COMPOSE) -f docker/nextcloud/docker-compose.yml up -d

stop-nextcloud:
	$(DOCKER_COMPOSE) -f docker/nextcloud/docker-compose.yml down

update-nextcloud: network
	$(DOCKER_COMPOSE) -f docker/nextcloud/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/nextcloud/docker-compose.yml up -d

logs-nextcloud:
	$(DOCKER_COMPOSE) -f docker/nextcloud/docker-compose.yml logs -f

# ================================
# Ollama
# ================================
start-ollama: network
	$(DOCKER_COMPOSE) -f docker/ollama/docker-compose.yml up -d

stop-ollama:
	$(DOCKER_COMPOSE) -f docker/ollama/docker-compose.yml down

update-ollama: network
	$(DOCKER_COMPOSE) -f docker/ollama/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/ollama/docker-compose.yml up -d

logs-ollama:
	$(DOCKER_COMPOSE) -f docker/ollama/docker-compose.yml logs -f

# ================================
# OnlyOffice
# ================================
start-onlyoffice: network
	$(DOCKER_COMPOSE) -f docker/onlyoffice/docker-compose.yml up -d

stop-onlyoffice:
	$(DOCKER_COMPOSE) -f docker/onlyoffice/docker-compose.yml down

update-onlyoffice: network
	$(DOCKER_COMPOSE) -f docker/onlyoffice/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/onlyoffice/docker-compose.yml up -d

logs-onlyoffice:
	$(DOCKER_COMPOSE) -f docker/onlyoffice/docker-compose.yml logs -f

# ================================
# Open WebUI
# ================================
start-open-webui: network
	$(DOCKER_COMPOSE) -f docker/open-webui/docker-compose.yml up -d

stop-open-webui:
	$(DOCKER_COMPOSE) -f docker/open-webui/docker-compose.yml down

update-open-webui: network
	$(DOCKER_COMPOSE) -f docker/open-webui/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/open-webui/docker-compose.yml up -d

logs-open-webui:
	$(DOCKER_COMPOSE) -f docker/open-webui/docker-compose.yml logs -f

# ================================
# OpenSpeedTest
# ================================
start-openspeedtest: network
	$(DOCKER_COMPOSE) -f docker/openspeedtest/docker-compose.yml up -d

stop-openspeedtest:
	$(DOCKER_COMPOSE) -f docker/openspeedtest/docker-compose.yml down

update-openspeedtest: network
	$(DOCKER_COMPOSE) -f docker/openspeedtest/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/openspeedtest/docker-compose.yml up -d

logs-openspeedtest:
	$(DOCKER_COMPOSE) -f docker/openspeedtest/docker-compose.yml logs -f

# ================================
# OpenWrt
# ================================
start-openwrt: network
	$(DOCKER_COMPOSE) -f docker/openwrt/docker-compose.yml up -d

stop-openwrt:
	$(DOCKER_COMPOSE) -f docker/openwrt/docker-compose.yml down

update-openwrt: network
	$(DOCKER_COMPOSE) -f docker/openwrt/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/openwrt/docker-compose.yml up -d

logs-openwrt:
	$(DOCKER_COMPOSE) -f docker/openwrt/docker-compose.yml logs -f

# ================================
# Portainer
# ================================
start-portainer: network
	$(DOCKER_COMPOSE) -f docker/portainer/docker-compose.yml up -d

stop-portainer:
	$(DOCKER_COMPOSE) -f docker/portainer/docker-compose.yml down

update-portainer: network
	$(DOCKER_COMPOSE) -f docker/portainer/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/portainer/docker-compose.yml up -d

logs-portainer:
	$(DOCKER_COMPOSE) -f docker/portainer/docker-compose.yml logs -f

# ================================
# Prowlarr
# ================================
start-prowlarr: network
	$(DOCKER_COMPOSE) -f docker/prowlarr/docker-compose.yml up -d

stop-prowlarr:
	$(DOCKER_COMPOSE) -f docker/prowlarr/docker-compose.yml down

update-prowlarr: network
	$(DOCKER_COMPOSE) -f docker/prowlarr/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/prowlarr/docker-compose.yml up -d

logs-prowlarr:
	$(DOCKER_COMPOSE) -f docker/prowlarr/docker-compose.yml logs -f

# ================================
# qBittorrent
# ================================
start-qbittorrent: network
	$(DOCKER_COMPOSE) -f docker/qbittorrent/docker-compose.yml up -d

stop-qbittorrent:
	$(DOCKER_COMPOSE) -f docker/qbittorrent/docker-compose.yml down

update-qbittorrent: network
	$(DOCKER_COMPOSE) -f docker/qbittorrent/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/qbittorrent/docker-compose.yml up -d

logs-qbittorrent:
	$(DOCKER_COMPOSE) -f docker/qbittorrent/docker-compose.yml logs -f

# ================================
# Radarr
# ================================
start-radarr: network
	$(DOCKER_COMPOSE) -f docker/radarr/docker-compose.yml up -d

stop-radarr:
	$(DOCKER_COMPOSE) -f docker/radarr/docker-compose.yml down

update-radarr: network
	$(DOCKER_COMPOSE) -f docker/radarr/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/radarr/docker-compose.yml up -d

logs-radarr:
	$(DOCKER_COMPOSE) -f docker/radarr/docker-compose.yml logs -f

# ================================
# PostgreSQL
# ================================
start-postgres: network
	$(DOCKER_COMPOSE) -f docker/postgres/docker-compose.yml up -d

stop-postgres:
	$(DOCKER_COMPOSE) -f docker/postgres/docker-compose.yml down

update-postgres: network
	$(DOCKER_COMPOSE) -f docker/postgres/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/postgres/docker-compose.yml up -d

logs-postgres:
	$(DOCKER_COMPOSE) -f docker/postgres/docker-compose.yml logs -f

# ================================
# Redis
# ================================
start-redis: network
	$(DOCKER_COMPOSE) -f docker/redis/docker-compose.yml up -d

stop-redis:
	$(DOCKER_COMPOSE) -f docker/redis/docker-compose.yml down

update-redis: network
	$(DOCKER_COMPOSE) -f docker/redis/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/redis/docker-compose.yml up -d

logs-redis:
	$(DOCKER_COMPOSE) -f docker/redis/docker-compose.yml logs -f

# ================================
# RustFS
# ================================
start-rustfs: network
	$(DOCKER_COMPOSE) -f docker/rustfs/docker-compose.yml up -d

stop-rustfs:
	$(DOCKER_COMPOSE) -f docker/rustfs/docker-compose.yml down

update-rustfs: network
	$(DOCKER_COMPOSE) -f docker/rustfs/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/rustfs/docker-compose.yml up -d

logs-rustfs:
	$(DOCKER_COMPOSE) -f docker/rustfs/docker-compose.yml logs -f

# ================================
# Ryot
# ================================
start-ryot: network
	$(DOCKER_COMPOSE) -f docker/ryot/docker-compose.yml up -d

stop-ryot:
	$(DOCKER_COMPOSE) -f docker/ryot/docker-compose.yml down

update-ryot: network
	$(DOCKER_COMPOSE) -f docker/ryot/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/ryot/docker-compose.yml up -d

logs-ryot:
	$(DOCKER_COMPOSE) -f docker/ryot/docker-compose.yml logs -f

# ================================
# SerpBear
# ================================
start-serpbear: network
	$(DOCKER_COMPOSE) -f docker/serpbear/docker-compose.yml up -d

stop-serpbear:
	$(DOCKER_COMPOSE) -f docker/serpbear/docker-compose.yml down

update-serpbear: network
	$(DOCKER_COMPOSE) -f docker/serpbear/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/serpbear/docker-compose.yml up -d

logs-serpbear:
	$(DOCKER_COMPOSE) -f docker/serpbear/docker-compose.yml logs -f

# ================================
# SmokePing
# ================================
start-smokeping: network
	$(DOCKER_COMPOSE) -f docker/smokeping/docker-compose.yml up -d

stop-smokeping:
	$(DOCKER_COMPOSE) -f docker/smokeping/docker-compose.yml down

update-smokeping: network
	$(DOCKER_COMPOSE) -f docker/smokeping/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/smokeping/docker-compose.yml up -d

logs-smokeping:
	$(DOCKER_COMPOSE) -f docker/smokeping/docker-compose.yml logs -f

# ================================
# Socks5
# ================================
start-socks5: network
	$(DOCKER_COMPOSE) -f docker/socks5/docker-compose.yaml up -d

stop-socks5:
	$(DOCKER_COMPOSE) -f docker/socks5/docker-compose.yaml down

update-socks5: network
	$(DOCKER_COMPOSE) -f docker/socks5/docker-compose.yaml pull
	$(DOCKER_COMPOSE) -f docker/socks5/docker-compose.yaml up -d

logs-socks5:
	$(DOCKER_COMPOSE) -f docker/socks5/docker-compose.yaml logs -f

# ================================
# Sonarr
# ================================
start-sonarr: network
	$(DOCKER_COMPOSE) -f docker/sonarr/docker-compose.yml up -d

stop-sonarr:
	$(DOCKER_COMPOSE) -f docker/sonarr/docker-compose.yml down

update-sonarr: network
	$(DOCKER_COMPOSE) -f docker/sonarr/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/sonarr/docker-compose.yml up -d

logs-sonarr:
	$(DOCKER_COMPOSE) -f docker/sonarr/docker-compose.yml logs -f

# ================================
# Stirling PDF
# ================================
start-stirling-pdf: network
	$(DOCKER_COMPOSE) -f docker/stirling-pdf/docker-compose.yml up -d

stop-stirling-pdf:
	$(DOCKER_COMPOSE) -f docker/stirling-pdf/docker-compose.yml down

update-stirling-pdf: network
	$(DOCKER_COMPOSE) -f docker/stirling-pdf/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/stirling-pdf/docker-compose.yml up -d

logs-stirling-pdf:
	$(DOCKER_COMPOSE) -f docker/stirling-pdf/docker-compose.yml logs -f


# ================================
# Traefik
# ================================
start-traefik: network
	$(DOCKER_COMPOSE) -f docker/traefik/docker-compose.yml up -d

stop-traefik:
	$(DOCKER_COMPOSE) -f docker/traefik/docker-compose.yml down

update-traefik: network
	$(DOCKER_COMPOSE) -f docker/traefik/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/traefik/docker-compose.yml up -d

logs-traefik:
	$(DOCKER_COMPOSE) -f docker/traefik/docker-compose.yml logs -f

traefik-cert-dump:
	@docker exec traefik cat /etc/traefik/certs/acme.json | python3 -c "import json,sys; data=json.load(sys.stdin); [print(c['domain']['main'], '->', c['certificate'][:60]+'...') for r in data.values() for c in r.get('Certificates',[]) if c]"
	@echo "(Use 'docker exec traefik cat /etc/traefik/certs/acme.json' for full output)"


# ================================
# Trek
# ================================
start-trek: network
	$(DOCKER_COMPOSE) -f docker/trek/docker-compose.yml up -d

stop-trek:
	$(DOCKER_COMPOSE) -f docker/trek/docker-compose.yml down

update-trek: network
	$(DOCKER_COMPOSE) -f docker/trek/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/trek/docker-compose.yml up -d

logs-trek:
	$(DOCKER_COMPOSE) -f docker/trek/docker-compose.yml logs -f


# ================================
# Uptime Kuma
# ================================
start-uptime-kuma: network
	$(DOCKER_COMPOSE) -f docker/uptime-kuma/docker-compose.yml up -d

stop-uptime-kuma:
	$(DOCKER_COMPOSE) -f docker/uptime-kuma/docker-compose.yml down

update-uptime-kuma: network
	$(DOCKER_COMPOSE) -f docker/uptime-kuma/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/uptime-kuma/docker-compose.yml up -d

logs-uptime-kuma:
	$(DOCKER_COMPOSE) -f docker/uptime-kuma/docker-compose.yml logs -f

# ================================
# Vaultwarden
# ================================
start-vaultwarden: network
	$(DOCKER_COMPOSE) -f docker/vaultwarden/docker-compose.yml up -d

stop-vaultwarden:
	$(DOCKER_COMPOSE) -f docker/vaultwarden/docker-compose.yml down

update-vaultwarden: network
	$(DOCKER_COMPOSE) -f docker/vaultwarden/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/vaultwarden/docker-compose.yml up -d

logs-vaultwarden:
	$(DOCKER_COMPOSE) -f docker/vaultwarden/docker-compose.yml logs -f

# ================================
# Wallos
# ================================
start-wallos: network
	$(DOCKER_COMPOSE) -f docker/wallos/docker-compose.yml up -d

stop-wallos:
	$(DOCKER_COMPOSE) -f docker/wallos/docker-compose.yml down

update-wallos: network
	$(DOCKER_COMPOSE) -f docker/wallos/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/wallos/docker-compose.yml up -d

logs-wallos:
	$(DOCKER_COMPOSE) -f docker/wallos/docker-compose.yml logs -f

# ================================
# Wealthfolio
# ================================
start-wealthfolio: network
	$(DOCKER_COMPOSE) -f docker/wealthfolio/docker-compose.yml up -d

stop-wealthfolio:
	$(DOCKER_COMPOSE) -f docker/wealthfolio/docker-compose.yml down

update-wealthfolio: network
	$(DOCKER_COMPOSE) -f docker/wealthfolio/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/wealthfolio/docker-compose.yml up -d

logs-wealthfolio:
	$(DOCKER_COMPOSE) -f docker/wealthfolio/docker-compose.yml logs -f

# ================================
# Webcheck
# ================================
start-webcheck: network
	$(DOCKER_COMPOSE) -f docker/webcheck/docker-compose.yml up -d

stop-webcheck:
	$(DOCKER_COMPOSE) -f docker/webcheck/docker-compose.yml down

update-webcheck: network
	$(DOCKER_COMPOSE) -f docker/webcheck/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/webcheck/docker-compose.yml up -d

logs-webcheck:
	$(DOCKER_COMPOSE) -f docker/webcheck/docker-compose.yml logs -f

# ================================
# WordPress
# ================================
start-wordpress: network
	$(DOCKER_COMPOSE) -f docker/wordpress/docker-compose.yml up -d

stop-wordpress:
	$(DOCKER_COMPOSE) -f docker/wordpress/docker-compose.yml down

update-wordpress: network
	$(DOCKER_COMPOSE) -f docker/wordpress/docker-compose.yml pull
	$(DOCKER_COMPOSE) -f docker/wordpress/docker-compose.yml up -d

logs-wordpress:
	$(DOCKER_COMPOSE) -f docker/wordpress/docker-compose.yml logs -f
