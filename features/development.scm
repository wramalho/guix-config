;; features/development.scm - Development tools configuration
(define-module (features development)
  #:use-module (gnu)
  #:use-module (gnu packages)
  #:use-module (gnu packages version-control)
  #:use-module (gnu packages python)
  #:use-module (gnu packages node)
  #:use-module (gnu packages rust)
  #:use-module (gnu packages golang)
  #:use-module (gnu services docker)
  #:export (development-services %development-packages))

(define development-services
  (list (service docker-service-type)))

(define %development-packages
  (list git
        gh
        python
        node
        rust
        go
        docker
        docker-compose))
