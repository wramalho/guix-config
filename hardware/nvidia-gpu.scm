;; hardware/nvidia-gpu.scm - NVIDIA GPU configuration
(define-module (hardware nvidia-gpu)
  #:use-module (gnu)
  #:use-module (nongnu packages nvidia)
  #:use-module (gnu services base)
  #:use-module (gnu services xorg)
  #:export (nvidia-gpu-configuration %nvidia-packages))

(define nvidia-gpu-configuration
  (list
    ;; Load NVIDIA kernel modules
    (simple-service 'nvidia-modules
                    kernel-module-loader-service-type
                    '("nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm"))))

(define %nvidia-packages
  (list nvidia-driver
        nvidia-settings))
