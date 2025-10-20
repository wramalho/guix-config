;; manifests/development.scm - Development tools manifest
(specifications->manifest
  '(;; Version control
    "git"
    "gh"
    "git-lfs"
    
    ;; Editors
    "emacs"
    "neovim"
    "vim"
    
    ;; Languages - Python
    "python"
    "python-pip"
    
    ;; Languages - JavaScript/TypeScript
    "node"
    "yarn"
    
    ;; Languages - Rust
    "rust"
    "rust-analyzer"
    "cargo"
    
    ;; Languages - Go
    "go"
    
    ;; Languages - Java
    "openjdk"
    
    ;; Build tools
    "cmake"
    "make"
    
    ;; Database clients
    "postgresql"
    "sqlite"
    
    ;; Containers
    "docker"
    "docker-compose"
    "podman"
    
    ;; CLI tools
    "ripgrep"
    "fd"
    "fzf"
    "bat"
    "zoxide"
    "jq"))
