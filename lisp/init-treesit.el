;;; init-treesit.el --- Tree-sitter grammar management -*- lexical-binding: t; -*-

(use-package treesit-auto
  :custom
  (treesit-auto-install 'prompt)
  :config
  (setq treesit-auto-langs '(java go gomod python typescript tsx json yaml bash))
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode 1))

(provide 'init-treesit)

