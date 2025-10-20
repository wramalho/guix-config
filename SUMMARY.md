# Guix System Configuration - Summary

## What You Have

A **clean, simple, single-file** Guix system configuration for your metis desktop.

## Structure (10 files total)

```
guix-config/
├── system.scm          # Main system config (single file!)
├── channels.scm        # Guix channels (guix + nonguix)
├── packages.scm        # User package manifest
├── flatpaks.txt        # ~80 Flatpak apps from your system
├── setup-nix.sh        # Nix setup helper
├── Makefile            # Convenient commands
├── README.md           # Full documentation
├── VERIFICATION.md     # Flatpak + Nix verification
├── LICENSE             # MIT
└── .gitignore          # Git ignore rules
```

## Key Features

### ✅ Three Package Managers
1. **Guix** - Primary (declarative, reproducible)
2. **Flatpak + Flathub** - GUI apps (auto-configured!)
3. **Nix + nixpkgs** - Additional packages (run alongside Guix)

### ✅ Hardware Support
- AMD CPU with `amd_pstate` driver
- NVIDIA GPU with proprietary drivers
- Wayland support enabled

### ✅ Services
- GNOME desktop
- PipeWire audio (PulseAudio + JACK + ALSA)
- Docker + libvirt/QEMU
- Tailscale + Syncthing
- OpenSSH (port 11000)
- Bluetooth, Printing (CUPS)

### ✅ User: Waldo Ramalho
- Username: wramalho
- Shell: Nushell
- Home: /home/wramalho

## Quick Commands

```bash
# System management
make switch         # Apply configuration
make update         # Update everything
make clean          # Clean old generations
make info          # Show system info

# Package installation
make install-pkgs       # Install Guix packages
make flatpak-install   # Install all Flatpaks
make nix-setup         # Setup Nix + nixpkgs
```

## What's Different from Before?

### ❌ Removed
- Multiple hosts (iris, livia) - only metis now
- Complex directory structure (hosts/, features/, hardware/, etc.)
- Multiple nested .scm files
- Separate manifests for gaming, desktop, development

### ✅ Added
- Single `system.scm` file (everything in one place)
- Flatpak + Flathub auto-configuration
- Nix service with flakes support
- Your actual Flatpak apps list (~80 apps)
- Nix setup helper script
- Better Makefile with package manager commands
- Clear verification documentation

### ✅ Updated
- User: William → Waldo Ramalho
- Simpler, cleaner structure
- Better documentation
- All-in-one approach

## Installation Flow

1. Boot Guix installer
2. Partition and mount disks
3. Clone this repo to `/mnt/etc/guix-config`
4. Update UUIDs in `system.scm`
5. `guix system init system.scm /mnt`
6. Reboot
7. `make update && make install-pkgs && make flatpak-install && make nix-setup`

## Git Repository

```bash
# Status
cd guix-config
git log --oneline

# Commits:
bada65a Add verification documentation for Flatpak and Nix setup
b7118d3 Simplify configuration structure
81708a8 Initial commit: Guix system configuration
```

## File Sizes

```bash
$ wc -l *.scm *.txt *.sh *.md
  211 system.scm       # Main config
   13 channels.scm     # Guix channels
   66 packages.scm     # Package manifest
  172 flatpaks.txt     # Flatpak apps
   27 setup-nix.sh     # Nix setup
  186 README.md        # Main docs
  124 VERIFICATION.md  # Verification
  ---
  799 lines total
```

Compared to the old structure with multiple files across many directories, this is **much cleaner**!

## Next Steps

1. Update UUIDs in `system.scm` to match your partitions
2. Review the configuration
3. Test with `make test`
4. Apply with `make switch`
5. Install packages and apps

## Support

- Read `README.md` for detailed usage
- Read `VERIFICATION.md` to verify Flatpak + Nix setup
- Check `make help` for available commands
- IRC: #guix on Libera.Chat

---

**Author**: Waldo Ramalho (wramalho)  
**License**: MIT  
**Date**: 2025
