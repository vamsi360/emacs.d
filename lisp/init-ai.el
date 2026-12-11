;;; init-ai.el --- Antigravity (agy) integration via agent-shell (ACP) -*- lexical-binding: t; -*-

;;; Commentary:
;; Integrates Google Antigravity CLI (`agy acp') into Emacs using `agent-shell'
;; over the Agent Client Protocol (ACP).

;;; Code:

(declare-function agent-shell-antigravity-make-authentication "agent-shell-antigravity")

(defun my/agent-shell-dot-subdir (subdir)
  "Store `agent-shell' runtime SUBDIR under `~/.emacs.d/var/agent-shell/'."
  (expand-file-name (file-name-concat "var/agent-shell" subdir)
                    user-emacs-directory))

(use-package agent-shell
  :commands (agent-shell
             agent-shell-toggle
             agent-shell-new-shell
             agent-shell-other-buffer
             agent-shell-send-dwim
             agent-shell-send-region
             agent-shell-send-file)
  :bind (("C-c a a" . agent-shell)
         ("C-c a t" . agent-shell-toggle)
         ("C-c a o" . agent-shell-other-buffer)
         ("C-c a s" . agent-shell-send-dwim)
         ("C-c a r" . agent-shell-send-region)
         ("C-c a f" . agent-shell-send-file))
  :custom
  ;; Default all `agent-shell' sessions to Google Antigravity
  (agent-shell-preferred-agent-config 'antigravity)
  ;; Keep project repos clean: store transcripts/screenshots under ~/.emacs.d/var/
  (agent-shell-dot-subdir-function #'my/agent-shell-dot-subdir))

(use-package agent-shell-antigravity
  :ensure nil
  :commands (agent-shell-antigravity-start-agent)
  :bind (("C-c a n" . agent-shell-antigravity-start-agent))
  :config
  ;; Resolve `agy' reliably even in GUI/daemon Emacs without shell PATH,
  ;; and run ACP commands inside the OS terminal sandbox.
  ;; Launch via `env' so Snap Emacs (`snap.emacs.emacs') transitions to
  ;; `unconfined' before exec'ing `agy'; otherwise Snap's `ux' rule bypasses
  ;; `/etc/apparmor.d/agy', disabling userns sandboxing and hiding `auto' mode.
  (setq agent-shell-antigravity-acp-command
        (list (or (executable-find "env") "/usr/bin/env")
              (or (executable-find "agy")
                  (expand-file-name "~/.local/bin/agy"))
              "acp" "--sandbox")
        ;; Auto-approve workspace edits and safe/sandboxed commands by default,
        ;; asking only before irreversible actions (cycle with C-<tab>)
        agent-shell-antigravity-default-config-options
        '(("mode" . "auto"))
        ;; Reuse cached Google account login from `agy' / `agy acp --login'
        agent-shell-antigravity-authentication
        (agent-shell-antigravity-make-authentication :login t)))

(provide 'init-ai)
;;; init-ai.el ends here
