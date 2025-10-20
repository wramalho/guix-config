;; features/gaming.scm - Gaming configuration
(define-module (features gaming)
  #:use-module (gnu)
  #:use-module (gnu services)
  #:use-module (gnu services games)
  #:use-module (gnu packages games)
  #:export (gaming-services %gaming-packages))

(define gaming-services
  (list (service gamemode-service-type)))

(define %gaming-packages
  (list ;; Game platforms
        steam
        lutris
        
        ;; Gaming tools
        mangohud
        gamescope))
