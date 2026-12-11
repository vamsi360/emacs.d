;;; init.el --- Main modular entry point -*- lexical-binding: t; -*-
;;; Commentary:

;;; Code:
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

;; Keep M-x customize writes out of init.el
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file))

;; Load modular configuration layers
(require 'init-core)
(require 'init-ui)
(require 'init-completion)
(require 'init-git)
(require 'init-treesit)
(require 'init-lsp)
(require 'init-ai)

;; Load language modules
(require 'lang-java)
(require 'lang-go)
(require 'lang-python)
(require 'lang-ts)

(provide 'init)
;;; init.el ends here
