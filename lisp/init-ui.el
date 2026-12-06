;;; init-ui.el --- Typography, line spacing, and color themes -*- lexical-binding: t; -*-

;; 1. Monospace Font with Fallback Chain
(defun my/setup-fonts ()
  "Configure default and fixed-pitch fonts safely for GUI frames."
  (when (display-graphic-p)
    (let ((font-family (cond
                        ;; ((find-font (font-spec :name "JetBrains Mono")) "JetBrains Mono")
                        ;; ((find-font (font-spec :name "Iosevka"))        "Iosevka")
                        ((find-font (font-spec :name "Fira Code"))      "Fira Code")
                        (t "Monospace")))
          ;; Height is in 1/10pt units (120 = 12pt, 130 = 13pt)
          (font-height 110))
      (set-face-attribute 'default nil :family font-family :height font-height :weight 'semi-bold)
      (set-face-attribute 'fixed-pitch nil :family font-family :height 1.0))))

;; Apply on startup and whenever a new daemon/client GUI frame is created
(my/setup-fonts)
(add-hook 'after-make-frame-functions
          (lambda (frame)
            (with-selected-frame frame
              (my/setup-fonts))))

;; 2. Line Spacing (extra vertical padding in pixels or relative float)
(setq-default line-spacing 0.15) ; Adds 15% extra vertical breathing room between lines

;; 3. Modern High-Contrast Themes (modus-themes is built-in on Emacs 28+, MELPA updates it)
(use-package modus-themes
  :custom
  (modus-themes-italic-constructs t)
  (modus-themes-bold-constructs t)
  (modus-themes-mixed-fonts t)
  (modus-themes-prompts '(bold intense))
  :config
  ;; Dark theme: 'modus-vivendi (or 'modus-vivendi-tinted)
  ;; Light theme: 'modus-operandi (or 'modus-operandi-tinted)
  (load-theme 'modus-vivendi-tinted :no-confirm)
  :bind ("<f5>" . modus-themes-toggle))

;; Optional Alternative: Ef-Themes (richer, warmer palette variants by the same author)
;; (use-package ef-themes
;;   :config
;;   (load-theme 'ef-night :no-confirm) ; Other great options: 'ef-bio, 'ef-summer, 'ef-day
;;   :bind ("<f5>" . ef-themes-toggle))

(provide 'init-ui)

;;; init-ui.el ends here
