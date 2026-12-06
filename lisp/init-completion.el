;;; init-completion.el --- Minibuffer and in-buffer completion -*- lexical-binding: t; -*-

;; 1. Vertical minibuffer UI (replaces Ivy / Ido)
(use-package vertico
  :custom
  (vertico-cycle t)       ; Wrap around at top/bottom of candidate list
  (vertico-count 15)      ; Show 15 candidates in M-x
  :init
  (vertico-mode 1))

;; 2. Persist M-x command history across restarts (sorts recent commands first)
(use-package savehist
  :ensure nil
  :init
  (savehist-mode 1))

;; 3. Fuzzy + out-of-order matching style
(use-package orderless
  :custom
  ;; Match space-separated tokens in any order, plus character-skipping flex fuzzy matching
  (orderless-matching-styles '(orderless-literal
                               orderless-regexp
                               orderless-flex))
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles basic partial-completion)))))

;; 4. Rich annotations in M-x (keybindings, docstrings, file permissions)
(use-package marginalia
  :init
  (marginalia-mode 1))

;; 5. Optional: Frecency sorting (ranks frequently/recently used M-x commands higher)
(use-package prescient
  :custom
  (prescient-filter-method '(literal regexp fuzzy))
  :config
  (prescient-persist-mode 1))

(use-package vertico-prescient
  :after (vertico prescient)
  :config
  (vertico-prescient-mode 1))

;; 6. Consult: Live-previewing search, buffer switching, and symbol jumping
(use-package consult
  :bind (;; Buffer & Project Switching
         ("C-x b"   . consult-buffer)           ; Buffers + recent files + bookmarks
         ("C-x p b" . consult-project-buffer)   ; Scoped strictly to current project
         ;; In-Buffer & Project-Wide Search
         ("C-s"     . consult-line)             ; Live fuzzy search in current buffer
         ("M-s r"   . consult-ripgrep)          ; Async project-wide ripgrep search
         ("M-s f"   . consult-find)             ; Async project-wide file finder
         ;; Code Navigation (works with Tree-sitter and Eglot/lsp-mode)
         ("M-g g"   . consult-goto-line)
         ("M-g i"   . consult-imenu)            ; Jump to functions/classes/methods
         ("M-g I"   . consult-imenu-multi)      ; Jump to symbols across open project buffers
         ("M-g e"   . consult-flymake)          ; Jump to diagnostics/errors
         ;; History & Registers
         ("M-y"     . consult-yank-pop))        ; Browse kill-ring with live preview
  :custom
  ;; Integrate Consult into native xref (M-? references & M-. definitions)
  (xref-show-xrefs-function #'consult-xref)
  (xref-show-definitions-function #'consult-xref)
  ;; Require manual preview key for expensive file previews in consult-buffer
  (consult-preview-key '(:debounce 0.2 any)))

;; 7. Embark: Contextual actions on minibuffer candidates and symbols at point
(use-package embark
  :bind (("C-."   . embark-act)                 ; Contextual menu for target at point/minibuffer
         ("C-;"   . embark-dwim)                ; Smart default action (e.g. jump to def/URL)
         ("C-h B" . embark-bindings))           ; Search all active keybindings via Vertico
  :init
  ;; Replace default C-h prefix help with searchable Vertico list
  (setq prefix-help-command #'embark-prefix-help-command))

;; 8. Embark-Consult Bridge: Export ripgrep/line results to wgrep/occur buffers
(use-package embark-consult
  :after (embark consult)
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))

;; 9. Optional: Edit exported ripgrep results directly in-place (project-wide refactor)
(use-package wgrep
  :custom
  (wgrep-auto-save-buffer t))

(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.15)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  :init
  (global-corfu-mode 1))

(use-package cape
  :init
  (add-to-list 'completion-at-point-functions #'cape-dabbrev)
  (add-to-list 'completion-at-point-functions #'cape-file))

(use-package which-key
  :init (which-key-mode 1))

(provide 'init-completion)
;;; init-completion.el ends here

