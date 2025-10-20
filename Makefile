# Makefile for Guix System Management
.PHONY: help build switch update clean rollback list test flatpak-install nix-setup

help:
	@echo "Guix System Management"
	@echo ""
	@echo "System:"
	@echo "  make build          - Build system configuration"
	@echo "  make switch         - Apply system configuration"
	@echo "  make update         - Update channels and packages"
	@echo "  make clean          - Clean old generations (30 days)"
	@echo "  make rollback       - Roll back to previous generation"
	@echo "  make list           - List system generations"
	@echo "  make test           - Test configuration syntax"
	@echo ""
	@echo "Packages:"
	@echo "  make install-pkgs   - Install packages from packages.scm"
	@echo "  make flatpak-install - Install all Flatpak applications"
	@echo "  make nix-setup      - Setup Nix with nixpkgs channel"
	@echo ""
	@echo "Info:"
	@echo "  make info           - Show system information"

build:
	@echo "Building system configuration..."
	guix system build system.scm

switch:
	@echo "Applying system configuration..."
	sudo -E guix system reconfigure system.scm

update:
	@echo "Updating Guix..."
	guix pull
	guix package -u
	@echo "Reconfiguring system..."
	sudo -E guix system reconfigure system.scm
	@echo "Update complete!"

clean:
	@echo "Cleaning old generations (30 days)..."
	guix package --delete-generations=30d
	sudo guix system delete-generations 30d
	guix gc
	@echo "Cleanup complete!"

rollback:
	@echo "Rolling back to previous generation..."
	sudo guix system roll-back

list:
	@echo "System generations:"
	@sudo guix system list-generations

test:
	@echo "Testing configuration..."
	guix system build system.scm --dry-run
	@echo "Configuration is valid!"

install-pkgs:
	@echo "Installing packages from packages.scm..."
	guix package -m packages.scm

flatpak-install:
	@echo "Installing Flatpak applications..."
	@echo "Adding Flathub repository..."
	@flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo || true
	@echo ""
	@echo "Installing apps (this may take a while)..."
	@grep -v "^#" flatpaks.txt | grep -v "^$$" | grep "^[a-z]" | while read app; do \
		echo "Installing $$app..."; \
		flatpak install -y flathub $$app 2>/dev/null || echo "  (already installed or not found)"; \
	done
	@echo ""
	@echo "Flatpak installation complete!"

nix-setup:
	@./setup-nix.sh

info:
	@echo "=== System Information ==="
	@echo ""
	@echo "Guix:"
	@guix describe
	@echo ""
	@echo "Nix:"
	@nix --version 2>/dev/null || echo "Nix not installed"
	@if command -v nix-channel >/dev/null 2>&1; then \
		echo ""; \
		echo "Nix channels:"; \
		nix-channel --list; \
	fi
	@echo ""
	@echo "Flatpak:"
	@flatpak --version
	@echo ""
	@echo "Flatpak remotes:"
	@flatpak remotes --system
	@echo ""
	@echo "Installed Flatpaks:"
	@flatpak list --app --columns=application | wc -l | xargs echo "  Count:"
