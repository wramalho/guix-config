# Makefile for Guix System Management
.PHONY: help build switch update clean test vm roll-back list-generations

HOST ?= metis
CONFIG_DIR = $(shell pwd)
CONFIG_FILE = $(CONFIG_DIR)/hosts/$(HOST).scm

help:
	@echo "Guix System Management Commands:"
	@echo ""
	@echo "  make build HOST=<hostname>        - Build system configuration"
	@echo "  make switch HOST=<hostname>       - Build and activate configuration"
	@echo "  make update                       - Update channels and packages"
	@echo "  make clean                        - Clean old generations (30d) and gc"
	@echo "  make clean-all                    - Clean all old generations and gc"
	@echo "  make test HOST=<hostname>         - Test configuration syntax"
	@echo "  make vm HOST=<hostname>           - Build and run VM"
	@echo "  make roll-back                    - Roll back to previous generation"
	@echo "  make list-generations             - List system generations"
	@echo "  make pull                         - Update Guix channels"
	@echo "  make describe                     - Show current configuration"
	@echo ""
	@echo "Available hosts: metis, iris, livia"
	@echo "Default host: $(HOST)"

build:
	@echo "Building configuration for $(HOST)..."
	guix system build $(CONFIG_FILE)

switch:
	@echo "Switching to configuration for $(HOST)..."
	sudo -E guix system reconfigure $(CONFIG_FILE)

update:
	@echo "Updating Guix system..."
	guix pull
	guix package -u
	sudo -E guix system reconfigure $(CONFIG_DIR)/config.scm
	@echo "Update complete!"

clean:
	@echo "Cleaning old generations (30 days)..."
	guix package --delete-generations=30d
	sudo guix system delete-generations 30d
	guix gc
	@echo "Cleanup complete!"

clean-all:
	@echo "WARNING: This will delete ALL old generations!"
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		guix package --delete-generations; \
		sudo guix system delete-generations; \
		guix gc; \
		echo "All generations cleaned!"; \
	else \
		echo "Cancelled."; \
	fi

test:
	@echo "Testing configuration for $(HOST)..."
	guix system build $(CONFIG_FILE) --dry-run
	@echo "Configuration is valid!"

vm:
	@echo "Building VM for $(HOST)..."
	guix system vm $(CONFIG_FILE)

roll-back:
	@echo "Rolling back to previous generation..."
	sudo guix system roll-back

list-generations:
	@echo "System generations:"
	sudo guix system list-generations

pull:
	@echo "Updating Guix channels..."
	guix pull

describe:
	@echo "Current Guix configuration:"
	guix describe

install-flatpaks:
	@echo "Installing Flatpak applications..."
	flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
	flatpak install -y flathub com.discordapp.Discord
	flatpak install -y flathub org.telegram.desktop
	flatpak install -y flathub com.obsproject.Studio
	flatpak install -y flathub org.mozilla.firefox
	flatpak install -y flathub com.spotify.Client
	flatpak install -y flathub com.valvesoftware.Steam
	flatpak install -y flathub net.lutris.Lutris
	flatpak install -y flathub io.github.zen_browser.zen
	@echo "Flatpak applications installed!"

install-manifests:
	@echo "Installing desktop packages..."
	guix package -m manifests/desktop.scm
	@echo "Installing development packages..."
	guix package -m manifests/development.scm
	@echo "Installing gaming packages..."
	guix package -m manifests/gaming.scm
	@echo "All manifests installed!"
