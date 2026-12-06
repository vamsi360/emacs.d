# Modular Emacs 29+ Configuration for Polyglot Engineering

A fast, low-latency, modular Emacs configuration tailored for **Java**, **Go**, **Python**, and **TypeScript** development. Built around native Emacs 29+ primitives (**Tree-sitter**, **Eglot**, **Flymake**, **Xref**, **Project.el**) paired with modern composable completion (**Vertico**, **Orderless**, **Consult**, **Embark**, **Corfu**, **Cape**).

---

## Table of Contents

1. [Architectural Philosophy](#1-architectural-philosophy)
2. [Directory Layout](#2-directory-layout)
3. [Performance & Runtime Tuning](#3-performance--runtime-tuning)
4. [System Prerequisites & Toolchains](#4-system-prerequisites--toolchains)
5. [Installation & First-Boot Setup](#5-installation--first-boot-setup)
6. [Module-by-Module Breakdown](#6-module-by-module-breakdown)
7. [Complete Keybindings Reference](#7-complete-keybindings-reference)
8. [Core Workflows](#8-core-workflows)
9. [Maintenance & Troubleshooting](#9-maintenance--troubleshooting)

---

## 1. Architectural Philosophy

* **Native-First Core:** Uses built-in **Eglot** rather than heavier external LSP monoliths, delegating diagnostics to `flymake`, symbol navigation to `xref`, hover docs to `eldoc` + `eldoc-box`, and project scoping to `project.el`.
* **Composable Completion:** Replaces legacy frameworks (`ido`, `ivy`, `helm`) with lightweight, `completing-read`-compliant packages (**Vertico** + **Orderless** + **Consult** + **Embark** for the minibuffer; **Corfu** + **Cape** for in-buffer popups).
* **Strict Separation of Concerns:** Pre-GUI initialization (`early-init.el`), package/GC plumbing (`init-core.el`), UI typography/themes (`init-ui.el`), navigation (`init-completion.el`), Tree-sitter (`init-treesit.el`), LSP/DAP (`init-lsp.el`), and language-specific rules (`lang-*.el`) live in isolated files under `lisp/`.
* **Zero Project Clutter:** All `~` backup files, `#auto-save#` files, and `.#lockfiles` are redirected into `~/.emacs.d/var/`.

---

## 2. Directory Layout

```text
~/.emacs.d/
├── .gitignore               # Excludes elpa/, eln-cache/, var/, tree-sitter/, custom.el
├── README.md                # Full architecture, setup, and keybinding documentation
├── early-init.el            # Pre-frame GC boost, chrome removal, 250x75 default window
├── init.el                  # Entry point loading modular lisp/ layers
├── custom.el                # Isolated M-x customize output (gitignored)
├── var/                     # Runtime state & recovery files (gitignored)
│   ├── backups/             # Numbered ~ backup files
│   ├── auto-saves/          # #auto-save# recovery files
│   └── locks/               # .#lockfiles
└── lisp/
    ├── init-core.el         # Package repos (GNU/NonGNU/MELPA), GCMH, IPC buffer, PATH
    ├── init-ui.el           # Fira Code Retina 11pt, line spacing, modus-themes
    ├── init-completion.el   # Vertico, Orderless, Marginalia, Consult, Embark, wgrep
    ├── init-treesit.el      # Automatic Tree-sitter grammar installation & mode mapping
    ├── init-lsp.el          # Built-in Eglot, Flymake, eldoc-box, Dape, Apheleia
    ├── lang-java.el         # eglot-java (Eclipse jdtls) + Maven/Gradle automation
    ├── lang-go.el           # go-ts-mode + gopls + format & organize imports on save
    ├── lang-python.el       # python-ts-mode + basedpyright + pet (.venv) + Ruff
    └── lang-ts.el           # typescript-ts-mode / tsx-ts-mode + ts-ls + Prettier

