;; shared/base-system.scm - Base system configurations
(define-module (shared base-system)
  #:use-module (gnu)
  #:use-module (gnu system)
  #:use-module (gnu packages shells)
  #:use-module (gnu packages version-control)
  #:use-module (gnu packages text-editors)
  #:use-module (gnu packages terminals)
  #:use-module (gnu packages admin)
  #:export (base-desktop-system 
            base-server-system
            %common-packages))

(define %common-packages
  (list git
        micro
        nushell
        ripgrep
        btop))

(define base-desktop-system
  (operating-system
    (locale "pt_BR.utf8")
    (timezone "America/Recife")
    (keyboard-layout (keyboard-layout "us" "intl"))
    
    ;; Base packages for desktop
    (packages (append %common-packages
                      %base-packages))
    
    ;; Base desktop services
    (services %desktop-services)))

(define base-server-system
  (operating-system
    (locale "pt_BR.utf8")
    (timezone "America/Recife")
    
    ;; Minimal packages for server
    (packages (append %common-packages
                      %base-packages))
    
    ;; Minimal services for server
    (services %base-services)))
