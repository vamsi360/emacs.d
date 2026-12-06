;;; lang-go.el --- Go development with gopls -*- lexical-binding: t; -*-

(defun my/go-mode-setup ()
  "Configure gopls and format/organize imports on save."
  (setq-local tab-width 4
              indent-tabs-mode t)
  (require 'dap-dlv-go)
  (add-hook 'before-save-hook #'lsp-format-buffer nil t)
  (add-hook 'before-save-hook #'lsp-organize-imports nil t)
  (lsp-deferred))

(use-package go-mode
  :mode "\\.go\\'"
  :hook ((go-mode go-ts-mode) . my/go-mode-setup))

;; Optional helper for struct tags (json, yaml, db)
(use-package go-tag
  :after go-mode
  :bind (:map go-ts-mode-map
              ("C-c t a" . go-tag-add)
              ("C-c t r" . go-tag-remove)))

(provide 'lang-go)

