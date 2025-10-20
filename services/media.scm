;; services/media.scm - Audio/Video services
(define-module (services media)
  #:use-module (gnu)
  #:use-module (gnu services)
  #:use-module (gnu services audio)
  #:use-module (gnu packages audio)
  #:use-module (gnu packages video)
  #:export (media-services %media-packages))

(define media-services
  (list (service pipewire-service-type
                 (pipewire-configuration
                   (enable-pulseaudio? #t)
                   (enable-jack? #t)
                   (enable-alsa? #t)))))

(define %media-packages
  (list pipewire
        wireplumber
        obs
        vlc
        mpv
        ffmpeg))
