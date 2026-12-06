;;; init-lsp.el --- Core LSP and debugging infrastructure -*- lexical-binding: t; -*-

(use-package yasnippet
  :config (yas-global-mode 1))

(use-package flycheck
  :init (global-flycheck-mode 1))

(use-package lsp-mode
  :commands (lsp lsp-deferred)
  :init
  (setq lsp-keymap-prefix "C-c l")
  :custom
  (lsp-log-io nil)                          ; Avoid logging huge JSON payloads
  (lsp-idle-delay 0.4)
  (lsp-completion-provider :none)           ; Let Corfu handle completion UI
  (lsp-headerline-breadcrumb-enable t)
  (lsp-enable-symbol-highlighting t)
  (lsp-enable-snippet t)
  (lsp-file-watch-threshold 3000)
  :hook
  (lsp-mode . lsp-enable-which-key-integration))

(use-package lsp-ui
  :after lsp-mode
  :custom
  (lsp-ui-doc-enable t)
  (lsp-ui-doc-position 'at-point)
  (lsp-ui-doc-delay 0.5)
  (lsp-ui-sideline-show-diagnostics t)
  (lsp-ui-sideline-show-code-actions t)
  :bind (:map lsp-ui-mode-map
              ("C-c l d" . lsp-ui-doc-glance)
              ("C-c l r" . lsp-ui-peek-find-references)))

(use-package dap-mode
  :after lsp-mode
  :config
  (dap-auto-configure-mode 1))

;; Async code formatter for Python (Ruff) and TypeScript (Prettier/Biome)
(use-package apheleia
  :config
  (apheleia-global-mode 1))

(provide 'init-lsp)
