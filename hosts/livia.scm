;; hosts/livia.scm - Minimal system configuration
(define-module (hosts livia)
  #:use-module (gnu)
  #:use-module (gnu system)
  #:use-module (gnu system file-systems)
  #:use-module (gnu bootloader)
  #:use-module (gnu bootloader grub)
  #:use-module (gnu services)
  #:use-module (gnu services desktop)
  #:use-module (gnu services ssh)
  #:use-module (gnu packages shells)
  #:use-module (gnu packages version-control)
  #:use-module (shared base-system)
  #:export (livia-config))

(define livia-config
  (operating-system
    (host-name "livia")
    (timezone "America/Recife")
    (locale "pt_BR.utf8")
    
    ;; Keyboard layout
    (keyboard-layout (keyboard-layout "us" "intl"))
    
    ;; Bootloader
    (bootloader
      (bootloader-configuration
        (bootloader grub-efi-bootloader)
        (targets '("/boot/efi"))))
    
    ;; File systems
    (file-systems
      (cons* (file-system
               (device (uuid "your-root-uuid-here"))
               (mount-point "/")
               (type "ext4"))
             (file-system
               (device (uuid "your-efi-uuid-here"))
               (mount-point "/boot/efi")
               (type "vfat"))
             %base-file-systems))
    
    ;; Users
    (users
      (cons* (user-account
               (name "wramalho")
               (group "users")
               (supplementary-groups '("wheel" "netdev" "audio" "video"))
               (shell (file-append nushell "/bin/nu")))
             %base-user-accounts))
    
    ;; Packages
    (packages
      (append
        %base-packages
        (list git micro nushell)))
    
    ;; Services
    (services
      (append
        %desktop-services
        (list (service openssh-service-type
                       (openssh-configuration
                         (port-number 11000))))))))
