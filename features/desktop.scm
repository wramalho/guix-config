;; features/desktop.scm - Desktop environment configuration
(define-module (features desktop)
  #:use-module (gnu)
  #:use-module (gnu services)
  #:use-module (gnu services desktop)
  #:use-module (gnu services audio)
  #:use-module (gnu services xorg)
  #:use-module (gnu packages gnome)
  #:use-module (gnu packages web-browsers)
  #:use-module (gnu packages video)
  #:export (%desktop-services %desktop-packages))

(define %desktop-services
  (append %desktop-services  ; Base Guix desktop services
          (list (service gnome-desktop-service-type)
                (service bluetooth-service-type
                         (bluetooth-configuration
                           (auto-enable? #t))))))

(define %desktop-packages
  (list firefox
        obs
        vlc
        gimp
        inkscape))
