;; system.scm - Metis system configuration
(use-modules (gnu)
             (gnu system)
             (gnu system file-systems)
             (gnu bootloader)
             (gnu bootloader grub)
             (gnu services)
             (gnu services base)
             (gnu services desktop)
             (gnu services networking)
             (gnu services ssh)
             (gnu services docker)
             (gnu services virtualization)
             (gnu services audio)
             (gnu services cups)
             (gnu services syncthing)
             (gnu services nix)
             (gnu packages shells)
             (gnu packages version-control)
             (gnu packages text-editors)
             (gnu packages linux)
             (gnu packages virtualization)
             (gnu packages gnome)
             (gnu packages package-management)
             (nongnu packages linux)
             (nongnu system linux-initrd))

(operating-system
  (host-name "metis")
  (timezone "America/Recife")
  (locale "pt_BR.utf8")
  
  ;; Keyboard layout
  (keyboard-layout (keyboard-layout "us" "intl"))
  
  ;; Use non-free Linux kernel for hardware support
  (kernel linux)
  (initrd microcode-initrd)
  (firmware (list linux-firmware))
  
  ;; Kernel arguments for AMD + NVIDIA
  (kernel-arguments
    '("quiet"
      "splash"
      "amd_pstate=active"
      "nvidia-drm.modeset=1"
      "nvidia.NVreg_PreserveVideoMemoryAllocations=1"))
  
  ;; Bootloader
  (bootloader
    (bootloader-configuration
      (bootloader grub-efi-bootloader)
      (targets '("/boot/efi"))
      (keyboard-layout keyboard-layout)))
  
  ;; File systems - UPDATE THESE UUIDs
  (file-systems
    (cons* (file-system
             (device (uuid "00a384e5-a442-45c6-8184-557b7fec529d"))
             (mount-point "/")
             (type "ext4"))
           (file-system
             (device (uuid "AD21-C95D"))
             (mount-point "/boot/efi")
             (type "vfat"))
           %base-file-systems))
  
  ;; Swap - UPDATE THIS UUID if you have swap
  (swap-devices
    (list (swap-space
            (target (uuid "f9b6d4e5-8c3a-4f1b-9e7d-2a6c8b5d4e3f")))))
  
  ;; User accounts
  (users
    (cons* (user-account
             (name "wramalho")
             (comment "Waldo Ramalho")
             (group "users")
             (supplementary-groups
               '("wheel"      ; sudo
                 "netdev"     ; network
                 "audio"      ; audio
                 "video"      ; video
                 "docker"     ; docker
                 "kvm"        ; virtualization
                 "libvirt"    ; libvirt
                 "input"      ; input devices
                 "lp"         ; printing
                 "scanner"))  ; scanning
             (home-directory "/home/wramalho")
             (shell (file-append nushell "/bin/nu")))
           %base-user-accounts))
  
  ;; System packages
  (packages
    (append
      (list ;; Core tools
            git
            gh
            micro
            nushell
            ripgrep
            fd
            fzf
            bat
            zoxide
            btop
            
            ;; Package managers
            flatpak
            nix
            
            ;; Development
            python
            node
            rust
            go
            docker
            docker-compose
            
            ;; Virtualization
            qemu
            virt-manager
            libvirt
            
            ;; Desktop apps
            firefox
            gnome
            
            ;; Hardware support
            amd-microcode)
      %base-packages))
  
  ;; Services
  (services
    (append
      (list ;; Desktop
            (service gnome-desktop-service-type)
            
            ;; Audio
            (service pipewire-service-type
                     (pipewire-configuration
                       (enable-pulseaudio? #t)
                       (enable-jack? #t)
                       (enable-alsa? #t)))
            
            ;; Networking
            (service network-manager-service-type)
            (service tailscale-service-type)
            
            ;; SSH
            (service openssh-service-type
                     (openssh-configuration
                       (port-number 11000)
                       (password-authentication? #t)
                       (permit-root-login 'prohibit-password)))
            
            ;; Syncthing
            (service syncthing-service-type
                     (syncthing-configuration
                       (user "wramalho")))
            
            ;; Docker
            (service docker-service-type)
            
            ;; Virtualization
            (service libvirt-service-type
                     (libvirt-configuration
                       (unix-sock-group "libvirt")))
            (service virtlog-service-type)
            
            ;; Bluetooth
            (service bluetooth-service-type
                     (bluetooth-configuration
                       (auto-enable? #t)))
            
            ;; Printing
            (service cups-service-type
                     (cups-configuration
                       (web-interface? #t)))
            
            ;; Flatpak with Flathub
            (service flatpak-service-type)
            
            ;; Nix package manager
            (service nix-service-type
                     (nix-configuration
                       (extra-config '("experimental-features = nix-command flakes"))))
            
            ;; Setup Flathub repository on activation
            (simple-service 'flathub-setup
                            activation-service-type
                            #~(begin
                                (use-modules (guix build utils))
                                (unless (file-exists? "/var/lib/flatpak/repo/flathub.trustedkeys.gpg")
                                  (system* #$(file-append flatpak "/bin/flatpak")
                                          "remote-add" "--if-not-exists" "--system"
                                          "flathub"
                                          "https://flathub.org/repo/flathub.flatpakrepo"))))
            
            ;; Hardware - AMD CPU
            (simple-service 'amd-cpu-modules
                            kernel-module-loader-service-type
                            '("amd_pstate"))
            
            ;; Hardware - NVIDIA GPU
            (simple-service 'nvidia-modules
                            kernel-module-loader-service-type
                            '("nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm")))
      
      %desktop-services)))
