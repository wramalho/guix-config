;; hosts/metis.scm - Gaming/Development Desktop
(define-module (hosts metis)
  #:use-module (gnu)
  #:use-module (gnu system)
  #:use-module (gnu system file-systems)
  #:use-module (gnu bootloader)
  #:use-module (gnu bootloader grub)
  #:use-module (gnu services)
  #:use-module (gnu services desktop)
  #:use-module (gnu services networking)
  #:use-module (gnu services ssh)
  #:use-module (gnu services docker)
  #:use-module (gnu services virtualization)
  #:use-module (gnu packages shells)
  #:use-module (gnu packages version-control)
  #:use-module (gnu packages text-editors)
  #:use-module (nongnu packages linux)
  #:use-module (nongnu system linux-initrd)
  #:use-module (shared base-system)
  #:use-module (features gaming)
  #:use-module (features desktop)
  #:use-module (features development)
  #:use-module (hardware amd-cpu)
  #:use-module (hardware nvidia-gpu)
  #:use-module (services virtualization)
  #:export (metis-config))

(define metis-config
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
    
    ;; Kernel arguments
    (kernel-arguments
      '("quiet"
        "splash"
        "amd_pstate=active"
        "nvidia-drm.modeset=1"))
    
    ;; Bootloader
    (bootloader
      (bootloader-configuration
        (bootloader grub-efi-bootloader)
        (targets '("/boot/efi"))
        (keyboard-layout keyboard-layout)))
    
    ;; File systems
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
    
    ;; Swap devices
    (swap-devices
      (list (swap-space
              (target (uuid "f9b6d4e5-8c3a-4f1b-9e7d-2a6c8b5d4e3f")))))
    
    ;; Users
    (users
      (cons* (user-account
               (name "wramalho")
               (comment "William Ramalho")
               (group "users")
               (supplementary-groups
                 '("wheel" "netdev" "audio" "video"
                   "docker" "kvm" "libvirt" "input"))
               (home-directory "/home/wramalho")
               (shell (file-append nushell "/bin/nu")))
             %base-user-accounts))
    
    ;; System-wide packages
    (packages
      (append
        %base-packages
        %gaming-packages
        %development-packages
        (list git micro nushell ripgrep zoxide btop)))
    
    ;; Services
    (services
      (append
        %desktop-services
        gaming-services
        development-services
        virtualization-services
        amd-cpu-configuration
        nvidia-gpu-configuration
        (list (service openssh-service-type
                       (openssh-configuration
                         (port-number 11000)
                         (password-authentication? #t)))
              (service tailscale-service-type)
              (service syncthing-service-type
                       (syncthing-configuration
                         (user "wramalho"))))))))
