;; hardware/amd-cpu.scm - AMD CPU configuration
(define-module (hardware amd-cpu)
  #:use-module (gnu)
  #:use-module (gnu packages linux)
  #:use-module (gnu services base)
  #:export (amd-cpu-configuration %amd-cpu-packages))

(define amd-cpu-configuration
  (list
    ;; Load AMD CPU modules
    (simple-service 'amd-cpu-modules
                    kernel-module-loader-service-type
                    '("amd_pstate"))))

(define %amd-cpu-packages
  (list amd-microcode))
