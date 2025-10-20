;; lib/flatpak.scm - Flatpak management helpers
(define-module (lib flatpak)
  #:use-module (guix gexp)
  #:export (flatpak-install-script
            flatpak-apps-list))

(define flatpak-apps-list
  '("com.discordapp.Discord"
    "org.telegram.desktop"
    "com.obsproject.Studio"
    "org.mozilla.firefox"
    "com.spotify.Client"
    "com.valvesoftware.Steam"
    "net.lutris.Lutris"
    "io.github.zen_browser.zen"))

(define flatpak-install-script
  (program-file "install-flatpaks"
    #~(begin
        (use-modules (ice-9 format))
        
        (define apps '#$flatpak-apps-list)
        
        (format #t "Installing Flatpak applications...~%")
        
        ;; Add Flathub repository
        (system* "flatpak" "remote-add" "--if-not-exists" "flathub"
                 "https://flathub.org/repo/flathub.flatpakrepo")
        
        ;; Install each app
        (for-each
          (lambda (app)
            (format #t "Installing ~a...~%" app)
            (system* "flatpak" "install" "-y" "flathub" app))
          apps)
        
        (format #t "All Flatpak applications installed!~%"))))
