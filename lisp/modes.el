;;; -*- lexical-binding: t; -*-
;; Copy PATH from shell only in GUI sessions (skip if launching from terminal)
(use-package exec-path-from-shell
  :if (display-graphic-p)
  :config
  (setq exec-path-from-shell-variables '("PATH" "MANPATH")
        exec-path-from-shell-arguments '("-l")) ; non-interactive login shell is much faster
  (exec-path-from-shell-initialize))

;; General language modes (lazy-loaded automatically by file extension)
(use-package markdown-mode
  :defer t)

(use-package haskell-mode
  :defer t)

(use-package rust-mode
  :defer t
  :hook (rust-mode . lsp-deferred))

(use-package vala-mode
  :defer t
  :hook (vala-mode . lsp-deferred))

;; Built-in C/C++ hooks
(add-hook 'c-mode-hook #'lsp-deferred)
(add-hook 'c++-mode-hook #'lsp-deferred)

;; Core LSP configuration (deferred until a language hook triggers lsp-deferred)
(use-package lsp-mode
  :commands lsp-deferred
  :init
  (setq lsp-keymap-prefix "C-c l")
  :config
  (when (fboundp 'lsp-enable-which-key-integration)
    (add-hook 'lsp-mode-hook #'lsp-enable-which-key-integration)))

(use-package lsp-ui
  :commands lsp-ui-mode
  :hook (lsp-mode . lsp-ui-mode)
  :config
  (setq lsp-ui-doc-enable t
        lsp-ui-doc-show-with-cursor t
        lsp-ui-sideline-enable t
        lsp-ui-sideline-show-hover t))

;; Autocompletion (deferred until opening a programming buffer)
(use-package company
  :hook (prog-mode . company-mode)
  :config
  (setq company-idle-delay 0.1
        company-minimum-prefix-length 1))

;; Syntax checking (deferred until LSP starts)
(use-package flycheck
  :hook (lsp-mode . flycheck-mode))

;; Language-specific LSP servers
(use-package lsp-haskell
  :hook (haskell-mode . lsp-deferred)
  :config
  (setq lsp-haskell-server-path "haskell-language-server-wrapper"
        lsp-haskell-server-args nil))

(use-package lsp-java
  :hook (java-mode . lsp-deferred))

(provide 'modes)
