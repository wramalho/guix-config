;; services/virtualization.scm - Virtualization services
(define-module (services virtualization)
  #:use-module (gnu)
  #:use-module (gnu services)
  #:use-module (gnu services virtualization)
  #:use-module (gnu packages virtualization)
  #:export (virtualization-services %virtualization-packages))

(define virtualization-services
  (list (service libvirt-service-type
                 (libvirt-configuration
                   (unix-sock-group "libvirt")))
        (service virtlog-service-type)))

(define %virtualization-packages
  (list qemu
        virt-manager
        libvirt))
