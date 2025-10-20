# Guix System Configuration

Clean and simple GNU Guix system configuration for **metis** gaming/development desktop.

## Features

✅ **Flatpak + Flathub** - Auto-configured on system activation  
✅ **Nix + nixpkgs** - Run alongside Guix for additional packages  
✅ **Gaming** - Steam, Heroic, RetroArch (via Flatpak)  
✅ **Development** - Python, Node, Rust, Go, Docker, Podman  
✅ **Virtualization** - QEMU/KVM, libvirt, virt-manager  
✅ **Desktop** - GNOME with PipeWire audio  
✅ **Hardware** - AMD CPU + NVIDIA GPU support  

## Quick Start

```bash
# Clone the repo
git clone https://github.com/yourusername/guix-config.git
cd guix-config

# Update your UUIDs in system.scm
blkid  # Find your partition UUIDs
nano system.scm

# Test and apply
make test
make switch
```

## Structure

```
guix-config/
├── system.scm          # Main system configuration
├── channels.scm        # Guix channels (includes nonguix)
├── packages.scm        # User packages manifest
├── flatpaks.txt        # List of Flatpak apps (~80 apps)
├── setup-nix.sh        # Setup Nix with nixpkgs
├── Makefile           # Convenient commands
└── README.md          # This file
```

## Package Managers

This system uses **three** package managers for maximum flexibility:

### 1. Guix (Primary)
```bash
# Search
guix search firefox

# Install
guix install firefox

# Update
guix package -u

# Install from manifest
guix package -m packages.scm
```

### 2. Flatpak (GUI Apps)
```bash
# Install all apps from flatpaks.txt
make flatpak-install

# Manual install
flatpak install flathub app.zen_browser.zen

# List installed
flatpak list

# Update
flatpak update
```

### 3. Nix (Additional Packages)
```bash
# Setup nixpkgs channel
make nix-setup

# Search
nix search nixpkgs firefox

# Install
nix-env -iA nixpkgs.firefox

# Update
nix-channel --update
nix-env -u
```

## System Management

```bash
# Build configuration
make build

# Apply configuration
make switch

# Update everything (Guix)
make update

# Clean old generations
make clean

# Roll back
make rollback

# List generations
make list

# Show system info
make info
```

## First Boot Setup

After installing the system:

```bash
# 1. Connect to WiFi
nmcli device wifi connect "SSID" password "password"

# 2. Update the system
cd /etc/guix-config
make update

# 3. Install user packages
make install-pkgs

# 4. Setup Nix
make nix-setup

# 5. Install Flatpaks
make flatpak-install

# 6. Enable Tailscale (optional)
sudo tailscale up
```

## Verification

Check that everything is configured:

```bash
# Check Flatpak + Flathub
flatpak remotes
# Should show: flathub (system)

# Check Nix + nixpkgs
nix-channel --list
# Should show: nixpkgs https://nixos.org/channels/nixpkgs-unstable

# Check Guix channels
guix describe
# Should show: guix and nonguix

# Full system info
make info
```

## Configuration Details

### System Specs
- **Host**: metis
- **User**: wramalho (Waldo Ramalho)
- **Shell**: Nushell
- **Desktop**: GNOME
- **Audio**: PipeWire (PulseAudio + JACK + ALSA)
- **Kernel**: Non-free Linux with NVIDIA drivers
- **Locale**: pt_BR.utf8
- **Timezone**: America/Recife

### Services Enabled
- ✅ GNOME Desktop
- ✅ PipeWire audio
- ✅ NetworkManager + Tailscale
- ✅ OpenSSH (port 11000)
- ✅ Syncthing
- ✅ Docker
- ✅ Libvirt/QEMU
- ✅ Bluetooth
- ✅ CUPS printing
- ✅ Flatpak
- ✅ Nix

### Hardware Support
- **AMD CPU**: `amd_pstate` driver + microcode
- **NVIDIA GPU**: Proprietary drivers with Wayland support
- **Kernel modules**: nvidia, nvidia_modeset, nvidia_uvm, nvidia_drm

## Flatpak Apps

The `flatpaks.txt` file includes ~80 applications organized by category:

- **Browsers**: Zen Browser
- **Communication**: Discord, Telegram, Matrix
- **Productivity**: Notesnook, Anytype, Todoist, etc.
- **Gaming**: Steam, Heroic, Bottles, RetroArch
- **Development**: Zed, Cherry Studio
- **Media**: Spotify, Stremio
- **And many more...**

Install all at once with `make flatpak-install`.

## Customization

### Change User
Edit `system.scm`:
```scheme
(name "wramalho")           ; Username
(comment "Waldo Ramalho")   ; Full name
(home-directory "/home/wramalho")
```

### Change Hostname
```scheme
(host-name "metis")  ; Change this
```

### Add/Remove Services
Edit the `services` list in `system.scm`.

### Add/Remove Packages
- **System**: Edit `(packages ...)` in `system.scm`
- **User**: Edit `packages.scm`
- **Flatpak**: Edit `flatpaks.txt`

## Channels

### Guix Channels
```scheme
;; channels.scm
guix     → Official GNU Guix
nonguix  → Non-free (NVIDIA, Steam, etc.)
```

Update: `guix pull`

### Nix Channels
```bash
nixpkgs → https://nixos.org/channels/nixpkgs-unstable
```

Setup: `make nix-setup`

## Tips & Tricks

### Use All Three Package Managers

```bash
# Try Guix first
guix search package-name

# If not in Guix, try Nix
nix search nixpkgs package-name

# If neither, try Flatpak
flatpak search package-name
```

### Debugging

```bash
# Test configuration
make test

# Build in VM
guix system vm system.scm

# View logs
journalctl -xe

# Check service status
herd status
```

### Performance

```bash
# Use multiple cores
export GUIX_BUILD_OPTIONS="--cores=8"

# Nix parallel builds
echo "max-jobs = auto" >> ~/.config/nix/nix.conf
```

### Cleanup

```bash
# Clean Guix (30 days)
make clean

# Clean Nix
nix-collect-garbage -d

# Clean Flatpak
flatpak uninstall --unused
```

## Resources

- [GNU Guix Manual](https://guix.gnu.org/manual/)
- [Nix Manual](https://nixos.org/manual/nix/stable/)
- [Flathub](https://flathub.org/)
- [Nonguix](https://gitlab.com/nonguix/nonguix)
- IRC: #guix on Libera.Chat

## Author

Waldo Ramalho (wramalho)

## License

MIT License
