;; scripts/build.scm - System build script
(define-module (scripts build)
  #:use-module (guix gexp)
  #:use-module (guix build utils)
  #:export (system-build-script))

(define system-build-script
  (program-file "build-system"
    #~(begin
        (use-modules (guix build utils)
                     (ice-9 match))
        
        (define (build-system host)
          (format #t "Building system configuration for ~a~%" host)
          (let ((config-file (string-append "/etc/guix-config/hosts/"
                                           host ".scm")))
            (unless (file-exists? config-file)
              (error "Configuration file not found" config-file))
            
            (system* "guix" "system" "build" config-file)))
        
        (define (reconfigure-system host)
          (format #t "Reconfiguring system for ~a~%" host)
          (let ((config-file (string-append "/etc/guix-config/hosts/"
                                           host ".scm")))
            (unless (file-exists? config-file)
              (error "Configuration file not found" config-file))
            
            (system* "sudo" "guix" "system" "reconfigure" config-file)))
        
        (match (cdr (command-line))
          (("build" host)
           (build-system host))
          (("switch" host)
           (reconfigure-system host))
          (_
           (format #t "Usage: build-system [build|switch] <hostname>~%"))))))
