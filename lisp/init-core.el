;;; init-core.el --- Package repos, GC, and environment -*- lexical-binding: t; -*-

(require 'package)
(setq package-archives
      '(("melpa"        . "https://melpa.org/packages/")
        ("melpa-stable" . "https://stable.melpa.org/packages/")
        ("gnu"          . "https://elpa.gnu.org/packages/")
        ("nongnu"       . "https://elpa.nongnu.org/nongnu/")))

(setq package-archive-priorities
      '(("gnu"          . 10)
        ("nongnu"       . 9)
        ("melpa"        . 8)
        ("melpa-stable" . 5)))

(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;; Tune subprocess read buffer (4 MB) for large jdtls/gopls JSON-RPC payloads
(setq read-process-output-max (* 4 1024 1024))

;; Garbage Collector Magic Hack
(use-package /gcmh
  :demand t
  :custom
  (gcmh-high-cons-threshold (* 128 1024 1024)) ; 128 MB
  (gcmh-idle-delay 5)
  :config
  (gcmh-mode 1))

;; Inherit JAVA_HOME, GOPATH, NVM, and Python venv paths in GUI Emacs
(use-package exec-path-from-shell
  :if (memq window-system '(mac ns x pgtk))
  :config
  (dolist (var '("PATH" "MANPATH" "JAVA_HOME" "GOPATH" "GOROOT" "NVM_DIR"))
    (add-to-list 'exec-path-from-shell-variables var))
  (exec-path-from-shell-initialize))

;; Sensible editing defaults
(setq-default indent-tabs-mode nil
              tab-width 4)
(global-auto-revert-mode 1)
(delete-selection-mode 1)
(column-number-mode 1)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(add-hook 'prog-mode-hook #'electric-pair-mode)

;; Store all backup (~), auto-save (#...#), and lock (.#...) files in dedicated directories
(let ((backup-dir (expand-file-name "var/backups/" user-emacs-directory))
      (autosave-dir (expand-file-name "var/auto-saves/" user-emacs-directory))
      (lock-dir (expand-file-name "var/locks/" user-emacs-directory)))
  (dolist (dir (list backup-dir autosave-dir lock-dir))
    (unless (file-exists-p dir)
      (make-directory dir t)))

  ;; Redirect ~ backup files
  (setq backup-directory-alist `(("." . ,backup-dir))
        backup-by-copying t          ; Preserve hardlinks/symlinks
        delete-old-versions t        ; Automatically purge excess numbered backups
        kept-new-versions 6
        kept-old-versions 2
        version-control t)           ; Use numbered backups (file.el.~1~)

  ;; Redirect #auto-save# files (Emacs 28+)
  (setq auto-save-file-name-transforms `((".*" ,autosave-dir t)))

  ;; Redirect .#lockfiles (Emacs 28+)
  (setq lock-file-name-transforms `((".*" ,lock-dir t))))

(provide 'init-core)
;;; init-core.el ends here

