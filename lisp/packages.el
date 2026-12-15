;;; -*- lexical-binding: t; -*-
(require 'package)
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")
        ("melpa-stable" . "https://stable.melpa.org/packages/")))
(package-initialize)

(unless (file-exists-p package-user-dir)
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

;; VTERM
(use-package vterm
  :bind (("C-c t" . vterm))
  :config
  (setq vterm-shell "/bin/zsh"
        vterm-max-scrollback 10000))

;; MAGIT
(use-package magit
  :bind ("C-x g" . magit-status)
  :config
  (setq magit-revert-buffers 'silent
        magit-refresh-status-buffer nil)
  (global-auto-revert-mode 1))

;; Icons & Modeline
(use-package nerd-icons
  :defer t)

(use-package doom-modeline
  :hook (after-init . doom-modeline-mode)
  :custom
  (doom-modeline-minor-modes t)
  (doom-modeline-icon t))

;; Theme
(use-package doom-themes
  :custom
  (doom-themes-enable-bold t)
  (doom-themes-enable-italic t)
  :config
  (load-theme 'doom-moonlight t)
  (doom-themes-visual-bell-config)
  (with-eval-after-load 'org
    (doom-themes-org-config)))

;; PDF Tools
(use-package pdf-tools
  :mode ("\\.pdf\\'" . pdf-view-mode)
  :hook (pdf-view-mode . (lambda () (display-line-numbers-mode 0)))
  :config
  (pdf-loader-install :no-query))

;; AUCTeX
(use-package auctex
  :defer t
  :hook ((LaTeX-mode . LaTeX-preview-setup)
         (LaTeX-mode . TeX-source-correlate-mode)
         (LaTeX-mode . TeX-PDF-mode))
  :config
  (setq TeX-auto-save t
        TeX-parse-self t
        TeX-save-query nil
        TeX-PDF-mode t
        TeX-source-correlate-mode t
        TeX-source-correlate-method 'synctex
        TeX-command-extra-options "-shell-escape"
        TeX-view-program-selection '((output-pdf "PDF Tools")
                                     (output-dvi "DVI Viewer")
                                     (output-html "HTML Viewer"))
        TeX-view-program-list '(("PDF Tools" TeX-pdf-tools-sync-view)))

  (with-eval-after-load 'latex
    (add-to-list 'LaTeX-verbatim-environments "minted")
    (add-to-list 'LaTeX-verbatim-environments "Verbatim")
    (add-to-list 'LaTeX-verbatim-macros-with-braces "minted")
    (add-to-list 'LaTeX-verbatim-macros-with-braces "Verbatim"))

  (add-hook 'TeX-after-compilation-finished-functions
            #'TeX-revert-document-buffer))

;; Smartparens
(use-package smartparens
  :hook ((smartparens-mode . show-smartparens-mode)
         ((prog-mode text-mode) . smartparens-mode)))

;; Clojure
(use-package clojure-mode
  :defer t)

(use-package cider
  :defer t)

;; Proof General
(use-package proof-general
  :defer t
  :init
  (setq proof-output-tooltips nil
        proof-three-window-enable t
        proof-delete-empty-windows nil
        proof-electric-terminator-enable t
        proof-shell-annotated-prompt-regexp "^<prompt>"))

(provide 'packages)
