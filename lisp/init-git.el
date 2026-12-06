;;; init-git.el --- Magit and diff-hl Git integration -*- lexical-binding: t; -*-

;; 1. Magit: Complete interactive Git porcelain inside Emacs
(use-package magit
  :bind (("C-x g"   . magit-status)
         ("C-c g b" . magit-blame-addition)
         ("C-c g l" . magit-log-buffer-file)
         ("C-c g d" . magit-diff-buffer-file))
  :custom
  ;; Display magit-status in the full current window rather than splitting awkwardly
  (magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1)
  ;; Highlight fine word-level differences inside diff hunks
  (magit-diff-refine-hunk 'all)
  ;; Save modified file-visiting buffers automatically when running Magit commands
  (magit-save-repository-buffers 'dontask))

;; 2. diff-hl: Fringe gutter indicators for uncommitted/staged changes
(use-package diff-hl
  :after magit
  :hook ((prog-mode          . diff-hl-mode)
         (text-mode          . diff-hl-mode)
         (dired-mode         . diff-hl-dired-mode)
         ;; Refresh gutter indicators immediately after staging/committing in Magit
         (magit-pre-refresh  . diff-hl-magit-pre-refresh)
         (magit-post-refresh . diff-hl-magit-post-refresh))
  :bind (:map diff-hl-mode-map
              ("C-c g n" . diff-hl-next-hunk)
              ("C-c g p" . diff-hl-previous-hunk)
              ("C-c g r" . diff-hl-revert-hunk)
              ("C-c g s" . diff-hl-stage-current-hunk))
  :config
  ;; Update fringe indicators live on buffer modification, not only on save
  (diff-hl-flydiff-mode 1)
  ;; Use margin indicators automatically when running Emacs inside a terminal (-nw)
  (unless (display-graphic-p)
    (diff-hl-margin-mode 1)))

;; 3. Forge: GitHub Pull Requests, issues, and reviews inside Magit
(use-package forge
  :after magit
  :custom
  ;; Store Forge's SQLite database inside var/ instead of ~/.emacs.d/ root
  (forge-database-file (expand-file-name "var/forge-database.sqlite" user-emacs-directory))
  ;; Show up to 20 open PRs and 10 open issues directly in magit-status
  (forge-topic-list-limit '(20 . 10))
  :bind (:map magit-status-mode-map
              ("C-c g p" . forge-list-pullreqs)
              ("C-c g i" . forge-list-issues)
              ("C-c g n" . forge-list-notifications)))
(provide 'init-git)
;;; init-git.el ends here
