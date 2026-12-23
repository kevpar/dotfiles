;;; -*- lexical-binding: t -*-

;;(server-start)

(setq
 inhibit-startup-screen t
 read-quoted-char-radix 16
 enable-recursive-minibuffers t
 visible-bell t
 backup-by-copying t
 read-file-name-completion-ignore-case t
 completion-ignore-case t
 custom-file (expand-file-name "custom.el" user-emacs-directory)
 org-goto-auto-isearch nil
;; org-default-notes-file "~/od/org/notes.org"
 initial-scratch-message nil
 fit-window-to-buffer-horizontally t
 tab-width 4)
; backup-directory-alist 

(when (file-exists-p custom-file)
  (load-file custom-file))

;;(setq find-program "C:\\msys64\\usr\\bin\\find.exe"
;;      diff-command "C:\\msys64\\usr\\bin\\diff.exe")

(pixel-scroll-precision-mode 1)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((dot . t)))

(winner-mode 1)
(windmove-default-keybindings)
(column-number-mode 1)
(delete-selection-mode 1)
(tool-bar-mode -1) ; Turn off the tool bar.
(menu-bar-mode -1) ; Turn off the menu bar.
(tab-bar-mode 1)
(save-place-mode 1)
(url-handler-mode 1) ; Allow opening URLs with C-x C-f.
(which-key-mode 1) ; When you start a key chord, pop up a list of possibilities.
(global-hl-line-mode 1) ; Highlight the current line.

;;(global-set-key (kbd "C-x C-b") 'ibuffer)
(keymap-global-set "C-x N" #'new-buffer)
(keymap-global-set "C-x R" #'rename-buffer)
(keymap-global-set "<backtab>" #'untab)
(keymap-global-set "C-x ," #'scroll-to-column)
(keymap-global-set "C-x B r" #'browse-rfc)

;;(setq-default indent-line-function #'tab-to-tab-stop)
;;(setq-default indent-line-function #'indent-normal)
;;(setq electric-indent-functions-without-reindent
;;      (cons 'indent-normal electric-indent-functions-without-reindent))

(require 'uniquify)
(setq uniquify-buffer-name-style 'forward)

(put 'scroll-left 'disabled nil)
(put 'narrow-to-region 'disabled nil)

(add-hook 'org-mode-hook 'visual-wrap-prefix-mode)

;(add-hook 'org-mode-hook 'auto-fill-mode)

;(add-hook 'org-mode-hook '(set-face-attribute org-level-1 :height 1.8))

;(eval '(set-face-attribute 'org-level-1 :height '1.8))

;#("foo bar" 0 3 (face bold) 3 4 nil 4 7 (face italic))

;((lambda (x) (+ x 50)) 20)


;; temp-buffer-window-show-hook

(defun new-buffer (name)
  "Creates a new empty buffer without needing to specify a file name, and
switches to it"
  (interactive
   (list (read-string "New buffer name (default \"new\"): " nil nil "new")))
  (let ((name (generate-new-buffer-name name))
	(buf (generate-new-buffer name)))
    (switch-to-buffer buf)))

(defun buffer-get-text (len)
  (buffer-substring (point) (min (point-max) (+ (point) len))))

(defun indent-normal ()
  (interactive)
  (let (indent)
    (save-excursion
      (beginning-of-line)
      (when (re-search-backward "^[^\n]" nil t)
	(let ((end (save-excursion (forward-line 1) (point))))
	  (skip-chars-forward " \t" end)
	  (setq indent (current-column)))))
    (message "indent: %d" indent)
    (cond ((/= indent 0) (indent-to indent))
	  (t (tab-to-tab-stop)))))

(defun untab ()
  "Removes a single tab of indentation from the start of the line, respecting
‘indent-tabs-mode’."
  (interactive)
  (let ((old-point (point))
	(bol (progn (beginning-of-line) (point))))
    (let ((tab (if indent-tabs-mode "\t" (make-string tab-width ? ))))
      (when (equal tab (buffer-get-text (length tab)))
	(delete-region (point) (+ (point) (length tab))))
      (goto-char (max bol (- old-point (length tab)))))))

(defun scroll-to-column ()
  "Scrolls left or right to put the current column at the left edge of the view."
  (interactive)
  (let ((cur-scroll (scroll-left 0))
	(cur-col (current-column)))
    (scroll-left (- cur-col cur-scroll))))

(defun browse-rfc (rfc)
  (interactive "nRFC number: ")
  (browse-url (format "https://www.rfc-editor.org/info/rfc%d" rfc)))

(require 'find-dired)

;;(setq find-ls-option find-ls-option-default-ls)
