;; packages.scm - User packages manifest
(specifications->manifest
  '(;; Core CLI tools
    "git"
    "gh"
    "git-lfs"
    "micro"
    "nushell"
    "ripgrep"
    "fd"
    "fzf"
    "bat"
    "eza"
    "zoxide"
    "btop"
    "htop"
    "neofetch"
    
    ;; Development - Python
    "python"
    "python-pip"
    "python-poetry"
    "ruff"
    
    ;; Development - JavaScript/Node
    "node"
    "yarn"
    "pnpm"
    
    ;; Development - Rust
    "rust"
    "rust-analyzer"
    "cargo"
    
    ;; Development - Go
    "go"
    
    ;; Development - Other
    "zig"
    
    ;; Editors
    "neovim"
    "emacs"
    
    ;; Build tools
    "cmake"
    "make"
    
    ;; Containers
    "docker"
    "docker-compose"
    "podman"
    
    ;; Databases
    "postgresql"
    "sqlite"
    
    ;; Networking
    "curl"
    "wget"
    "nmap"
    "wireguard-tools"
    
    ;; Virtualization
    "qemu"
    "virt-manager"
    
    ;; System tools
    "p7zip"
    "unzip"
    "zip"
    "jq"
    "yq"))
