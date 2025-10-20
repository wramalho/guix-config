;; hosts/iris.scm - Raspberry Pi 4 Server
(define-module (hosts iris)
  #:use-module (gnu)
  #:use-module (gnu system)
  #:use-module (gnu system file-systems)
  #:use-module (gnu bootloader)
  #:use-module (gnu bootloader u-boot)
  #:use-module (gnu services)
  #:use-module (gnu services base)
  #:use-module (gnu services networking)
  #:use-module (gnu services ssh)
  #:use-module (gnu packages shells)
  #:use-module (gnu packages version-control)
  #:use-module (gnu packages text-editors)
  #:use-module (shared base-system)
  #:export (iris-config))

(define iris-config
  (operating-system
    (host-name "iris")
    (timezone "America/Recife")
    (locale "pt_BR.utf8")
    
    ;; Keyboard layout
    (keyboard-layout (keyboard-layout "us" "intl"))
    
    ;; ARM64 specific bootloader
    (bootloader
      (bootloader-configuration
        (bootloader u-boot-raspberry-pi-4-bootloader)
        (targets '("/boot/firmware"))))
    
    ;; File systems
    (file-systems
      (cons* (file-system
               (device (uuid "your-root-uuid-here"))
               (mount-point "/")
               (type "ext4"))
             %base-file-systems))
    
    ;; Users
    (users
      (cons* (user-account
               (name "wramalho")
               (comment "William Ramalho")
               (group "users")
               (supplementary-groups '("wheel" "netdev"))
               (home-directory "/home/wramalho")
               (shell (file-append nushell "/bin/nu")))
             %base-user-accounts))
    
    ;; Minimal server packages
    (packages
      (append
        %base-packages
        (list git micro nushell ripgrep btop)))
    
    ;; Minimal server services
    (services
      (append
        %base-services
        (list (service openssh-service-type
                       (openssh-configuration
                         (port-number 11000)
                         (password-authentication? #t)))
              (service tailscale-service-type)
              (service dhcp-client-service-type))))))
