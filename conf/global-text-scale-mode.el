;;; global-text-scale-mode.el --- Adjust font size in all buffers.  -*- lexical-binding: t; -*-

;; http://www.emacswiki.org/emacs/GlobalTextScaleMode

(require 'face-remap)

(define-globalized-minor-mode
  db/global-text-scale-mode
  text-scale-mode
  (lambda () (text-scale-mode 1))
  :group 'display)

(defun db/global-text-scale-adjust (inc)
  (interactive)
  (text-scale-set 1)
  (kill-local-variable 'text-scale-mode-amount)
  (setq-default text-scale-mode-amount (+ (default-value 'text-scale-mode-amount) inc))
  (db/global-text-scale-mode 1))

(global-set-key (kbd "s-0") (lambda () (interactive)
                              (db/global-text-scale-adjust (- (default-value 'text-scale-mode-amount)))
                              (db/global-text-scale-mode -1)))
(global-set-key (kbd "s-+") (lambda () (interactive) (db/global-text-scale-adjust 1)))
(global-set-key (kbd "s-=") (lambda () (interactive) (db/global-text-scale-adjust 1)))
(global-set-key (kbd "s--") (lambda () (interactive) (db/global-text-scale-adjust -1)))
