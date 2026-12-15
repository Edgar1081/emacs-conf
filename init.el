;;; -*- lexical-binding: t; -*-
;; Maximize GC threshold and disable regex file-name handlers during startup
(defvar default-file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil
      gc-cons-threshold most-positive-fixnum)

;; Restore GC and file handlers after startup completes
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq file-name-handler-alist default-file-name-handler-alist
                  gc-cons-threshold (* 16 1024 1024))
            (message "Emacs ready in %.2f seconds (%d GCs)."
                     (float-time (time-subtract after-init-time before-init-time))
                     gcs-done)))

;; Moving windows
(global-set-key [M-left]  'windmove-left)
(global-set-key [M-right] 'windmove-right)
(global-set-key [M-up]    'windmove-up)
(global-set-key [M-down]  'windmove-down)

;; Auto revert mode to reload changes on disk
(setq global-auto-revert-non-file-buffers t)
(global-auto-revert-mode 1)

;; Focus new Window bottom
(defun split-and-follow-horizontally ()
  (interactive)
  (split-window-below)
  (balance-windows)
  (other-window 1))

(global-set-key (kbd "C-x 2") 'split-and-follow-horizontally)

;; Focus new Window side
(defun split-and-follow-vertically ()
  (interactive)
  (split-window-right)
  (balance-windows)
  (other-window 1))

(global-set-key (kbd "C-x 3") 'split-and-follow-vertically)

;; Disable startup screen use short y/n answers
(setq inhibit-startup-message t
      use-short-answers t)

;; Start server safely
(require 'server)
(unless (server-running-p)
  (server-start))

;; Full screen at start
(add-to-list 'default-frame-alist '(fullscreen . maximized))
(add-to-list 'default-frame-alist '(undecorated . t))

;; Disable toolbar, scrollbar, and menu bar
(tool-bar-mode -1)
(scroll-bar-mode -1)
(menu-bar-mode -1)

;; Line column numbers
(global-display-line-numbers-mode t)
(setq column-number-mode t)

;; Font
(add-to-list 'default-frame-alist '(font . "JetBrainsMono Nerd Font-12"))

;; Transparency
(add-to-list 'default-frame-alist '(alpha . (85 . 85)))

;; Replace selected text
(delete-selection-mode 1)

;; Load config files
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))
(load "welcome.el")
(load "packages.el")
(load "org-config.el")
(load "modes.el")
