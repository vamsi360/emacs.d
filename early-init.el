;;; early-init.el --- Pre-initialization tuning -*- lexical-binding: t; -*-

;; Maximize GC threshold during startup; gcmh-mode resets this after init
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

;; Prevent package.el from loading packages before init.el configures archives
(setq package-enable-at-startup nil)

;; Disable unnecessary GUI elements early
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

;; Set default window size (250 columns wide x 75 rows tall)
(push '(width . 250) default-frame-alist)
(push '(height . 75) default-frame-alist)
(setq initial-frame-alist default-frame-alist)

;; prevent font size changes from changing window size
(setq frame-inhibit-implied-resize t)

(setq inhibit-startup-screen t)

;;; early-init.el ends here

