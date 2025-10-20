;; hardware/graphics.scm - Graphics drivers configuration
(define-module (hardware graphics)
  #:use-module (gnu)
  #:use-module (gnu packages gl)
  #:use-module (gnu packages vulkan)
  #:use-module (gnu packages xorg)
  #:export (%graphics-packages))

(define %graphics-packages
  (list mesa
        mesa-utils
        vulkan-loader
        vulkan-tools
        libva
        libva-utils))
