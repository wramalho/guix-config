;; config.scm - Main system configuration
(use-modules (gnu)
             (gnu system)
             (gnu system file-systems)
             (gnu system bootloader)
             (gnu bootloader grub)
             (gnu services)
             (gnu services desktop)
             (gnu services networking)
             (gnu services virtualization)
             (gnu services audio)
             (gnu services games)
             (gnu services docker)
             (gnu services ssh)
             (gnu services syncthing)
             (gnu services xorg)
             (gnu services linux)
             (gnu packages)
             (gnu packages audio)
             (gnu packages games)
             (gnu packages virtualization)
             (gnu packages version-control)
             (gnu packages shells)
             (gnu packages terminals)
             (gnu packages text-editors)
             (nongnu packages linux)
             (nongnu system linux-initrd)
             (hosts metis)
             (hosts iris)
             (hosts livia))

;; Host selection based on hostname
(define %current-host
  (cond ((string=? (gethostname) "metis") metis-config)
        ((string=? (gethostname) "iris") iris-config)
        ((string=? (gethostname) "livia") livia-config)
        (else metis-config))) ; default

%current-host
