;; scripts/update.scm - System update script
(define-module (scripts update)
  #:use-module (guix gexp)
  #:export (system-update-script))

(define system-update-script
  (program-file "update-system"
    #~(begin
        (use-modules (guix build utils))
        
        (define (update-channels)
          (format #t "Updating Guix channels...~%")
          (system* "guix" "pull"))
        
        (define (upgrade-packages)
          (format #t "Upgrading packages...~%")
          (system* "guix" "package" "-u"))
        
        (define (upgrade-system)
          (format #t "Upgrading system...~%")
          (system* "sudo" "guix" "system" "reconfigure" 
                   "/etc/config.scm"))
        
        (define (clean-old-generations days)
          (format #t "Cleaning generations older than ~a days...~%" days)
          (system* "guix" "package" "--delete-generations"
                   (string-append (number->string days) "d"))
          (system* "sudo" "guix" "system" "delete-generations"
                   (string-append (number->string days) "d")))
        
        (define (garbage-collect)
          (format #t "Running garbage collector...~%")
          (system* "guix" "gc"))
        
        ;; Main update workflow
        (update-channels)
        (upgrade-packages)
        (upgrade-system)
        (clean-old-generations 30)
        (garbage-collect))))
