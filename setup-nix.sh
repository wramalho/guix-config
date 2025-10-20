#!/usr/bin/env bash
# Setup Nix with nixpkgs channel

set -e

echo "Setting up Nix package manager..."

# Add nixpkgs channel if not already added
if ! nix-channel --list | grep -q nixpkgs; then
    echo "Adding nixpkgs channel..."
    nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs
else
    echo "nixpkgs channel already configured"
fi

# Update channels
echo "Updating Nix channels..."
nix-channel --update

# Enable flakes (if not already enabled)
mkdir -p ~/.config/nix
if ! grep -q "experimental-features" ~/.config/nix/nix.conf 2>/dev/null; then
    echo "Enabling Nix flakes..."
    echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf
fi

echo ""
echo "Nix setup complete!"
echo ""
echo "Test with:"
echo "  nix-channel --list"
echo "  nix search nixpkgs firefox"
echo "  nix-env -iA nixpkgs.hello"
