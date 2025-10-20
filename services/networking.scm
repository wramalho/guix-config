;; services/networking.scm - Network services
(define-module (services networking)
  #:use-module (gnu)
  #:use-module (gnu services)
  #:use-module (gnu services networking)
  #:use-module (gnu packages networking)
  #:export (networking-services %networking-packages))

(define networking-services
  (list (service network-manager-service-type)
        (service tailscale-service-type)))

(define %networking-packages
  (list networkmanager
        tailscale
        wireguard-tools
        curl
        wget))
