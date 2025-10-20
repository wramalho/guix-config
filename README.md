# Guix System Configuration

A modular and organized GNU Guix system configuration for multiple hosts.

## Overview

This repository contains declarative system configurations for:
- **metis**: Gaming/Development desktop (AMD CPU + NVIDIA GPU)
- **iris**: Raspberry Pi 4 server
- **livia**: Minimal system configuration

## Structure

```
guix-config/
├── config.scm              # Main entry point
├── channels.scm            # Channel configuration
├── hosts/                  # Host-specific configurations
│   ├── metis.scm
│   ├── iris.scm
│   └── livia.scm
├── shared/                 # Shared base configurations
│   └── base-system.scm
├── features/               # Feature modules
│   ├── gaming.scm
│   ├── desktop.scm
│   └── development.scm
├── hardware/               # Hardware-specific configurations
│   ├── amd-cpu.scm
│   ├── nvidia-gpu.scm
│   └── graphics.scm
├── services/               # Service configurations
│   ├── virtualization.scm
│   ├── networking.scm
│   └── media.scm
├── lib/                    # Helper libraries
│   ├── helpers.scm
│   └── flatpak.scm
├── manifests/              # Package manifests
│   ├── desktop.scm
│   ├── development.scm
│   └── gaming.scm
├── scripts/                # Utility scripts
│   ├── build.scm
│   └── update.scm
└── Makefile               # Convenient make targets
```

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/yourusername/guix-config.git
cd guix-config
```

### 2. Update UUIDs

Edit the host configuration files in `hosts/` and update the UUIDs to match your system:

```bash
# Find your partition UUIDs
sudo blkid
```

### 3. Build the system

```bash
# Test the configuration
make test HOST=metis

# Build the system
make build HOST=metis

# Switch to the new configuration
make switch HOST=metis
```

## Usage

### Common Commands

```bash
# Build system configuration
make build HOST=metis

# Switch to new configuration
make switch HOST=metis

# Update channels and packages
make update

# Clean old generations
make clean

# Test configuration
make test HOST=metis

# Roll back to previous generation
make roll-back

# List all generations
make list-generations
```

### Manual Commands

```bash
# Update channels
guix pull

# Reconfigure system
sudo -E guix system reconfigure /etc/guix-config/config.scm

# Install packages from manifest
guix package -m manifests/desktop.scm

# Update user packages
guix package -u

# Clean old generations (older than 30 days)
guix package --delete-generations=30d
sudo guix system delete-generations 30d
guix gc
```

### Installing Flatpak Applications

```bash
# Run the flatpak installation script
guix repl lib/flatpak.scm
```

## Features

### metis (Gaming/Development Desktop)

- **Hardware**: AMD CPU, NVIDIA GPU
- **Desktop**: GNOME
- **Gaming**: Steam, Lutris, GameMode, MangoHUD
- **Development**: Docker, QEMU/KVM, multiple programming languages
- **Audio**: PipeWire with low-latency support
- **Networking**: Tailscale, NetworkManager

### iris (Raspberry Pi 4 Server)

- **Hardware**: ARM64 (aarch64)
- **Services**: SSH, Tailscale
- **Minimal**: Server-focused configuration

### livia (Minimal System)

- **Desktop**: Basic desktop environment
- **Minimal**: Essential packages only

## Customization

### Adding a New Host

1. Create a new file in `hosts/`:

```scheme
;; hosts/newhost.scm
(define-module (hosts newhost)
  #:use-module (gnu)
  #:use-module (shared base-system)
  #:export (newhost-config))

(define newhost-config
  (operating-system
    ;; ... configuration
  ))
```

2. Add the host to `config.scm`:

```scheme
(use-modules ... (hosts newhost))

(define %current-host
  (cond ((string=? (gethostname) "newhost") newhost-config)
        ...))
```

### Adding Features

Create feature modules in `features/`:

```scheme
;; features/myfeature.scm
(define-module (features myfeature)
  #:use-module (gnu)
  #:export (myfeature-services %myfeature-packages))

(define myfeature-services
  (list ...))

(define %myfeature-packages
  (list ...))
```

## Channels

This configuration uses:
- **guix**: Official Guix channel
- **nonguix**: Non-free software (NVIDIA drivers, Steam, etc.)

Update channels:

```bash
guix pull
```

## Tips

### Debugging

```bash
# Dry-run to check configuration
guix system build config.scm --dry-run

# Build in a VM for testing
guix system vm config.scm

# View system logs
journalctl -xe
```

### Performance

```bash
# Use multiple cores for building
export GUIX_BUILD_OPTIONS="--cores=8"

# Enable substitutes for faster builds
guix-daemon --substitute-urls="https://ci.guix.gnu.org https://bordeaux.guix.gnu.org"
```

## Resources

- [GNU Guix Manual](https://guix.gnu.org/manual/)
- [Guix Cookbook](https://guix.gnu.org/cookbook/)
- [Nonguix Channel](https://gitlab.com/nonguix/nonguix)

## License

MIT License - See LICENSE file for details

## Author

William Ramalho (wramalho)
