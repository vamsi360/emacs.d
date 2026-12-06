;;; lang-ts.el --- TypeScript and TSX development -*- lexical-binding: t; -*-

(defun my/ts-mode-setup ()
  (setq-local typescript-ts-mode-indent-offset 2
              tab-width 2)
  (lsp-deferred))

(add-hook 'typescript-ts-mode-hook #'my/ts-mode-setup)
(add-hook 'tsx-ts-mode-hook #'my/ts-mode-setup)

;; Ensure .ts and .tsx open in Tree-sitter modes
(add-to-list 'auto-mode-alist '("\\.ts\\'"  . typescript-ts-mode))
(add-to-list 'auto-mode-alist '("\\.tsx\\'" . tsx-ts-mode))

(provide 'lang-ts)
