;;; lang-python.el --- Python development with Pyright and Ruff -*- lexical-binding: t; -*-

(use-package lsp-pyright
  :after lsp-mode
  :custom
  (lsp-pyright-langserver-command "basedpyright") ; Falls back to "pyright" if installed
  (lsp-pyright-auto-import-completions t)
  (lsp-pyright-typechecking-mode "standard"))

;; Automatically detect .venv (uv, poetry, virtualenv, conda) per project
(use-package pet
  :config
  (add-hook 'python-base-mode-hook 'pet-mode -10))

(defun my/python-mode-setup ()
  (require 'lsp-pyright)
  (require 'dap-python)
  (setq-local dap-python-debugger 'debugpy)
  (lsp-deferred))

(add-hook 'python-mode-hook #'my/python-mode-setup)
(add-hook 'python-ts-mode-hook #'my/python-mode-setup)

;; Use Ruff via Apheleia for fast formatting + import sorting on save
(with-eval-after-load 'apheleia
  (setf (alist-get 'python-mode apheleia-mode-alist) '(ruff-isort ruff))
  (setf (alist-get 'python-ts-mode apheleia-mode-alist) '(ruff-isort ruff)))

(provide 'lang-python)
