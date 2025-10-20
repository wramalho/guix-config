;; lib/helpers.scm - Utility functions
(define-module (lib helpers)
  #:use-module (gnu)
  #:use-module (guix gexp)
  #:use-module (gnu services desktop)
  #:export (simple-desktop-entry
            merge-services
            add-packages))

(define* (simple-desktop-entry name exec #:key
                               (comment "")
                               (icon "application-x-executable")
                               (categories '("Utility")))
  "Create a simple desktop entry."
  (desktop-entry
    (name name)
    (comment comment)
    (exec exec)
    (icon icon)
    (categories categories)))

(define (merge-services . service-lists)
  "Merge multiple service lists."
  (apply append service-lists))

(define (add-packages base-packages additional-packages)
  "Add additional packages to base packages."
  (append base-packages additional-packages))
