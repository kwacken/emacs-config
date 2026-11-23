;;; post-init.el --- Post Init -*- lexical-binding: t; -*-

;; Author: James Cherti, Casey
;; Package-Requires: ((emacs "29.1"))
;; Keywords: maint
;; Version: 1.3.0
;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Commentary:

;;; Code:

;; Required for init

(use-package compile-angel
  :demand t :ensure (:wait t)
  :custom
  (compile-angel-verbose t)
  (compile-angel-excluded-files
   '("/init.el" "/early-init.el" "/pre-init.el" "/post-init.el" "/pre-early-init.el" "/post-early-init.el"
     "/xenops.el"))
  :config
  (compile-angel-on-load-mode 1))

(use-package gcmh
  :demand t :ensure (:wait t)
  :custom
  (gcmh-idle-delay 'auto)
  (gcmh-auto-idle-delay-factor 10)
  (gcmh-high-cons-threshold milk-emacs-gc-cons-threshold)
  :config
  (gcmh-mode))

(use-package exec-path-from-shell
  :demand t
  :config
  (exec-path-from-shell-initialize))

;; Emacs built-ins

(defmacro use-feature (name &rest args)
  "Same as `use-package', but for pre-installed packages.
NAME and ARGS are as in `use-package'."
  (declare (indent defun))
  `(use-package ,name
     :ensure nil
     ,@args))

(use-feature emacs
  :bind (([remap capitalize-word] . capitalize-dwim)
         ([remap downcase-word]   . downcase-dwim)
         ([remap upcase-word]     . upcase-dwim))
  :hook
  ((elpaca-after-init . auto-save-visited-mode)
   (elpaca-after-init . column-number-mode)
   (elpaca-after-init . minibuffer-depth-indicate-mode))
  :custom
  (custom-file nil)

  (delete-trailing-lines     nil)
  (inhibit-eol-conversion    t)

  (large-file-warning-threshold  100000000)

  (user-full-name "Zachery Casey")
  (user-mail-address "caseyz@bu.edu")
  :config
  (setq-default tabify-regexp "^\t* [ \t]+"))

(use-feature autorevert
  :commands (auto-revert-mode)
  :hook (elpaca-after-init . global-auto-revert-mode)
  :custom
  (auto-revert-interval 3)
  (auto-revert-remote-files nil)
  (auto-revert-use-notify t)
  (auto-revert-avoid-polling nil)
  (auto-revert-verbose t))

(use-feature server
  :hook (elpaca-after-init . (lambda ()
                               (require 'server)
                               (unless (server-running-p) (server-start)))))

(use-feature recentf
  :commands (recentf-mode recentf-cleanup)
  :hook (elpaca-after-init . recentf-mode)
  :custom
  (recentf-max-menu-items  100)
  (recentf-max-saved-items 100)
  (recentf-auto-cleanup (if (daemonp) 300 'never))
  (recentf-exclude
   (list "\\.tar$" "\\.tbz2$" "\\.tbz$" "\\.tgz$" "\\.bz2$"
         "\\.bz$" "\\.gz$" "\\.gzip$" "\\.xz$" "\\.zip$"
         "\\.7z$" "\\.rar$"
         "COMMIT_EDITMSG\\'"
         "\\.\\(?:gz\\|gif\\|svg\\|png\\|jpe?g\\|bmp\\|xpm\\)$"
         "-autoloads\\.el$" "autoload\\.el$"))
  :config
  (add-hook 'kill-emacs-hook #'recentf-cleanup -90))

(use-feature savehist
  :commands (savehist-mode savehist-save)
  :hook (elpaca-after-init . savehist-mode)
  :custom
  (savehist-autosave-interval 600)
  (savehist-additional-variables
   '(kill-ring register-alist mark-ring global-mark-ring search-ring regexp-search-ring)))

(use-feature saveplace
  :commands (save-place-mode save-place-local-mode)
  :hook (elpaca-after-init . save-place-mode)
  :custom
  (save-place-limit 400))

(use-feature which-key
  :commands which-key-mode
  :hook (elpaca-after-init . which-key-mode)
  :custom
  (which-key-sort-order           'which-key-local-then-key-order)
  (which-key-show-early-on-C-h    t)
  (which-key-idle-delay           3)
  (which-key-idle-secondary-delay 1e-100))

(use-feature winner
  :commands winner-mode
  :hook (elpaca-after-init . winner-mode)
  :bind* (:map window-management-map
               ("z" . winner-undo)
               ("Z" . winner-redo))
  :custom
  (winner-dont-bind-my-keys t))

(use-feature hl-line
  :hook (program-mode . hl-line-mode))

(use-feature dired
  :custom
  (dired-auto-revert-buffer t)
  (dired-dwim-target        t)
  (dired-recursive-copies  'always)
  (dired-recursive-deletes 'top)

  (dired-hide-details-hide-symlink-targets nil))

(use-feature eww
  :custom
  (eww-search-prefix      "https://html.duckduckgo.com/html?q=")
  (eww-download-directory "~/dl/")
  (eww-header-line-format nil))

(use-feature url
  :custom
  (url-privacy-level '(email cookies lastloc)))

(use-feature browse-url
  :custom
  (browse-url-browser-function           'eww-browse-url)
  (browse-url-secondary-browser-function 'browse-url-firefox))

;; TODO Fix this

(set-fontset-font "fontset-standard" 'latin
                  (font-spec :family "Iosevka Milk"
                             :size 13))

(set-fontset-font "fontset-standard" 'han
                  (font-spec :family "Sarasa Term J"
                             :size 13))

(set-fontset-font "fontset-standard" 'kana
                  (font-spec :family "Sarasa Term J"
                             :size 13))

(add-to-list 'default-frame-alist `(font . "fontset-standard"))

(create-fontset-from-fontset-spec "-*-*-*-*-*-*-*-*-*-*-*-*-fontset-variable")

(set-fontset-font "fontset-variable" 'latin
                  (font-spec :family "Sarasa Gothic J"
                             :size 13))

(set-fontset-font "fontset-variable" 'han
                  (font-spec :family "Sarasa Gothic J"
                             :size 13))

(set-fontset-font "fontset-variable" 'kana
                  (font-spec :family "Sarasa Gothic J"
                             :size 13))

(set-face-attribute 'variable-pitch nil :font "fontset-variable" :fontset "fontset-variable")

;; Remote packages

(use-package ef-themes
  :ensure t
  :init (ef-themes-take-over-modus-themes-mode 1)
  :custom
  (modus-themes-mixed-fonts t)
  (modus-themes-italic-constructs t)
  (modus-themes-to-rotate '(ef-deuteranopia-dark ef-tritanopia-dark))
  :config
  (modus-themes-load-theme 'ef-tritanopia-dark))

(use-package doom-modeline
  :ensure t :commands doom-modeline-mode
  :hook (elpaca-after-init . doom-modeline-mode)
  :custom
  (doom-modeline-bar-width 0)
  (doom-modeline-height 0)
  (doom-modeline-major-mode-icon nil)
  (doom-modeline-buffer-file-name-style 'buffer-name)
  (doom-modeline-icon t)
  (doom-modeline-buffer-encoding nil)
  (doom-modeline-indent-info nil)
  (mode-line-right-align-edge 'right-fringe))

(use-package nerd-icons
  :custom
  (nerd-icons-font-family "Symbols Nerd Font Mono"))

(use-package vim-tab-bar
  :commands vim-tab-bar-mode
  :hook (elpaca-after-init . vim-tab-bar-mode)
  :custom
  (tab-bar-show 1)
  (tab-bar-format ))

(bind-keys* :prefix-map tab-management-map
            :prefix "C-/"
            ("t" . tab-bar-new-tab)
            ("2" . tab-bar-new-tab)
            ("0" . tab-bar-close-tab)
            ("3" . tab-bar-detach-tab)
            ("d" . dired-other-tab)
            ("f" . tab-bar-switch-to-next-tab)
            ("b" . tab-bar-switch-to-prev-tab)
            ("C-f" . tab-bar-switch-to-next-tab)
            ("C-b" . tab-bar-switch-to-prev-tab))

(use-package treemacs
  :bind ("C-\\" . treemacs)
  :config
  (treemacs-follow-mode t)
  (treemacs-filewatch-mode t)
  (treemacs-fringe-indicator-mode 'always))

(use-package treemacs-tab-bar
  :after treemacs
  :config (treemacs-set-scope-type 'Tabs))

(use-package treemacs-nerd-icons
  :after treemacs
  :config
  (treemacs-nerd-icons-config))

(use-package dirvish
  :bind (:map dirvish-mode-map
              ("?" . dirvish-dispatch)
              ("v" . dirvish-vc-menu)
              ("M-f" . dirvish-history-go-forward)
              ("M-b" . dirvish-history-go-backward)
              ("TAB" . dirvish-subtree-toggle)
              ("/"   . dirvish-fd))
  :init
  (dirvish-override-dired-mode)
  :custom
  (dirvish-mode-line-format '(:left (sort symlink) :right (omit yank index)))
  (dirvish-attributes '(vc-state subtree-state nerd-icons collapse git-msg file-time file-size)
                      dirvish-side-attributes
                      '(vc-state nerd-icons collapse file-size)))


(use-package vertico
  :ensure t :commands vertico-mode
  :hook (elpaca-after-init . vertico-mode)
  :bind (:map vertico-map
              ("RET"   . vertico-directory-enter)
              ("M-DEL" . vertico-directory-delete-word))
  :custom
  (vertico-preselect     'first)
  (vertico-scroll-margin 0)
  (vertico-cycle         t)
  (vertico-resize        t))

(use-feature vertico-buffer    :after vertico)
(use-feature vertico-flat      :after vertico)
(use-feature vertico-indexed   :after vertico)
(use-feature vertico-directory :after vertico
  :bind (:map vertico-map
              ("RET"   . vertico-directory-enter)
              ("M-DEL" . vertico-directory-delete-word)))
(use-feature vertico-quick     :after vertico
  :bind (:map vertico-map
              ("C-;" . vertico-quick-insert)))
(use-feature vertico-repeat     :after vertico
  :bind (("M-R" . vertico-repeat-select))
  :hook (minibuffer-setup . vertico-repeat-save))
(use-feature vertico-multiform  :after vertico
  :hook (elpaca-after-init . vertico-multiform-mode)
  :custom
  (vertico-multiform-commands   '((embark-prefix-help-command grid)))
  (vertico-multiform-categories '((file   grid))))

(use-package orderless
  :ensure t
  :custom
  (orderless-matching-styles     '(orderless-initialism orderless-literal orderless-regexp))
  (orderless-component-separator #'orderless-escapable-split-on-space)
  (orderless-style-dispatchers   '(orderless-file-ext-dispatch orderless-affix-dispatch))
  :config
  (defun orderless-file-ext-dispatch (word _index _total)
    (when (and (or minibuffer-completing-file-name (derived-mode-p 'eshell-mode))
               (string-match-p "\\`\\.." word))
      `(orderless-regexp . ,(concat "\\." (substring word 1) "$")))))

(use-package marginalia
  :ensure t :commands (marginalia-mode marginalia-cycle)
  :hook (elpaca-after-init . marginalia-mode))

(use-package corfu
  :ensure t :commands global-corfu-mode
  :hook (elpaca-after-init . global-corfu-mode)
  :bind (:map corfu-map
              ([tab]     . corfu-next)
              ([backtab] . corfu-previous)
              ("M-m"     . corfu-move-to-minibuffer))
  :custom
  (corfu-auto       t)
  (corfu-cycle      t)
  (corfu-preselect  'first)
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 2)
  (text-mode-ispell-word-completion nil)
  (tab-always-indent 'complete)
  (read-extended-command-predicate #'command-completion-default-include-p)
  :init
  (defun corfu-move-to-minibuffer ()
    (interactive)
    (when completion-in-region--data
      (let ((completion-extra-properties corfu--extra)
            completion-cycle-threshold completion-cycling)
	    (apply #'consult-completion-in-region completion-in-region--data))))
  :config
  (add-to-list 'corfu-continue-commands #'corfu-move-to-minibuffer))

(use-feature corfu-info :after corfu)
(use-feature corfu-popupinfo
  :after corfu :commands corfu-popupinfo-mode
  :hook (corfu-mode . corfu-popupinfo-mode)
  :custom
  (corfu-popupinfo-delay '(0.5 . 0.1)))
(use-feature corfu-quick :after corfu
  :bind (:map corfu-map ("C-;" . corfu-quick-insert)))
(use-feature corfu-history
  :after corfu :commands corfu-history-mode
  :hook (corfu-mode . corfu-history-mode))

(use-package nerd-icons-corfu
  :after corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(use-feature dabbrev
  :bind (("M-/" . dabbrev-completion)
         ("C-M-/" . dabbrev-expand))
  :config
  (add-to-list 'dabbrev-ignored-buffer-regexps "\\` ")
  (add-to-list 'dabbrev-ignored-buffer-modes 'authinfo-mode)
  (add-to-list 'dabbrev-ignored-buffer-modes 'doc-view-mode)
  (add-to-list 'dabbrev-ignored-buffer-modes 'pdf-view-mode)
  (add-to-list 'dabbrev-ignored-buffer-modes 'tags-table-mode))

(use-package cape
  :ensure t
  :commands (cape-dabbrev cape-file cape-elisp-block)
  :bind ("C-c c" . cape-prefix-map)
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-elisp-block))

(use-package embark
  :ensure t
  :bind (("C-." . embark-act)
         ("M-." . embark-dwim)
         ([remap describe-bindings]  . embark-bindings)
         :map embark-general-map
         ("I" . embark-inject)
         :map embark-variable-map
         ("e" . embark-act-with-eval)
         :map embark-expression-map
         ("e" . embark-act-with-eval)
         :map embark-defun-map
         ("e" . embark-act-with-eval))

  :custom
  (embark-indicators '(embark-which-key-indicator
                       embark-highlight-indicator
                       embark-isearch-highlight-indicator))
  (prefix-help-command #'embark-prefix-help-command)

  :config
  (add-to-list 'display-buffer-alist
               '("\\`\\*Embark Collect \\(Live\\|Completions\\)\\*"
                 nil
                 (window-parameters (mode-line-format . none))))

  ;; Use which-key based indicator
  (defun embark-which-key-indicator ()
    "An embark indicator that displays keymaps using which-key.
The which-key help message will show the type and value of the
current target followed by an ellipsis if there are further
targets."
    (lambda (&optional keymap targets prefix)
      (if (null keymap)
          (which-key--hide-popup-ignore-command)
        (which-key--show-keymap
         (if (eq (plist-get (car targets) :type) 'embark-become)
             "Become"
           (format "Act on %s '%s'%s"
                   (plist-get (car targets) :type)
                   (embark--truncate-target (plist-get (car targets) :target))
                   (if (cdr targets) "…" "")))
         (if prefix
             (pcase (lookup-key keymap prefix 'accept-default)
               ((and (pred keymapp) km) km)
               (_ (key-binding prefix 'accept-default)))
           keymap)
         nil nil t (lambda (binding) (not (string-suffix-p "-argument" (cdr binding))))))))

  (advice-add #'embark-completing-read-prompter
              :around
              #'embark-hide-which-key-indicator)
  (defun embark-hide-which-key-indicator (fn &rest args)
    "Hide the which-key indicator immediately when using the completing-read prompter."
    (which-key--hide-popup-ignore-command)
    (let ((embark-indicators
           (remq #'embark-which-key-indicator embark-indicators)))
      (apply fn args)))

  ;; Elisp eval action
  (defun embark-act-with-eval (expression)
    "Evaluate EXPRESSION and call `embark-act' on the result."
    (interactive "sExpression: ")
    (with-temp-buffer
      (insert (eval (read expression)))
      (embark-act)))

  ;; Insert into active minibuffer
  (defun embark-inject (str)
    (interactive "sString: ")
    (let ((win (active-minibuffer-window)))
      (unless win
        (user-error "No active minibuffer"))
      (select-window win)
      (delete-minibuffer-contents)
      (insert str))))

(use-feature minibuffer
  :bind (("C-\\" . minibuffer-send-down)
         ("C-/"  . minibuffer-send-up)
         ("C-_"  . other-window-minibuffer))

  :hook ((minibuffer-setup . cursor-intangible-mode))

  :custom
  (enable-recursive-minibuffers      t)
  (read-extended-command-predicate   #'command-completion-default-include-p)
  (completion-styles             '(orderless basic))
  (completion-category-defaults  nil)
  (completion-category-overrides '((file (styles partial-completion))))
  (minibuffer-prompt-properties  '(read-only t cursor-intangible
                                             t face minibuffer-prompt))
  (minibuffer-follows-selected-frame nil)

  :init
  (defun minibuffer-send-down ()
    "Send down to minibuffer, even if it is not selected."
    (interactive)
    (when-let (minibuffer (active-minibuffer-window))
      (with-selected-window minibuffer
        (execute-kbd-macro [down]))))

  (defun minibuffer-send-up ()
    "Send up to minibuffer, even if it is not selected."
    (interactive)
    (when-let (minibuffer (active-minibuffer-window))
      (with-selected-window minibuffer
        (execute-kbd-macro [up]))))

  (defun other-window-minibuffer ()
    "Go between minibuffer and windows."
    (interactive)
    (defvar switch-to-minibuffer-prev-window nil)
    (if (window-minibuffer-p (selected-window))
        (select-window (or switch-to-minibuffer-prev-window
                           (minibuffer-selected-window)))
      (when-let (minibuffer (active-minibuffer-window))
        (setq switch-to-minibuffer-prev-window (selected-window))
        (select-window minibuffer))))

  (defun abort-minibuffer-if-active-advice (keyboard-quit)
    "Abort any active minibuffer or call KEYBOARD-QUIT."
    (if-let ((minibuffer (active-minibuffer-window)))
        (progn
          (switch-to-buffer (window-buffer minibuffer))
          (abort-minibuffers))
      (funcall keyboard-quit)))

  :config
  (advice-add #'keyboard-quit :around #'abort-minibuffer-if-active-advice))

(use-package embark-consult
  :ensure t
  :hook (embark-collect-mode . consult-preview-at-point-mode))

(use-package consult
  :ensure t
  :bind (("M-y" . consult-yank-pop)

         ("M-;" . consult-register-store)
         ("M-:" . consult-register-load)

         ("C-M-;" . bookmark-set)
         ("C-M-:" . consult-bookmark)

         ("C-x C-k k" . consult-kmacro)
         ("C-x b"   . consult-buffer)
         ("C-x j b" . consult-buffer-other-window)
         ("C-x l b" . consult-buffer-other-frame)

         ("C-h S" . consult-info)

         (:map goto-map
               ("g"   . consult-goto-line)
               ("M-g" . consult-goto-line)
               ("o"   . consult-outline)
               ("m"   . consult-mark)
               ("k"   . consult-global-mark)
               ("i"   . consult-imenu)
               ("I"   . consult-imenu-multi))
         (:map search-map
               ("l" . consult-line)
               ("L" . consult-line-multi)
               ("k" . consult-keep-lines)
               ("u" . consult-focus-lines)
               ("f" . consult-find)
               ("g" . consult-ripgrep)
               ("G" . consult-git-grep))))

;; TODO consult-notes
;; TODO consult-eglot

(use-package avy
  :ensure t :commands avy-goto-char-2
  :bind ("C-;" . avy-goto-char-2)
  :custom
  (avy-all-windows 'all-frames)
  (avy-style       'at-full)
  (avy-background  nil))

(use-package link-hint
  :ensure t :after avy :commands link-hint-open-link
  :bind ("C-:" . link-hint-open-link)
  :custom
  (link-hint-message nil)
  (link-hint-restore t))

(use-package ctrlf
  :ensure t :commands ctrlf-mode
  :hook (elpaca-after-init . ctrlf-mode)
  :bind (("M-s p" . consult-ctrlf-history)
         :map ctrlf-minibuffer-mode-map
         ("C-;" . avy-ctrlf))
  :custom
  (ctrlf-default-search-style 'fuzzy)
  :config
  (require 'avy)
  (defun embark-ctrlf-forward (str)
    "Prompt for string in the minibuffer and start ctrlf-forward."
    (interactive "sSearch: ")
    (ctrlf-forward ctrlf-default-search-style nil str nil t))

  (defun embark-ctrlf-backward (str)
    "Prompt for string in the minibuffer and start ctrlf-forward."
    (interactive "sSearch: ")
    (setq ctrlf--backward-p t)
    (ctrlf--start str))

  (defun consult-ctrlf-history ()
    "Read a search string with completion from the ctrlf history.

This replaces the current search string if ctrlf is active, and
starts a new ctrlf session otherwise."
    (interactive)
    (ctrlf-forward ctrlf-default-search-style nil
                   (consult--read
                    ctrlf-search-history
                    :prompt "CTRLF search: "
                    :category 'consult-ctrlf-history
                    :history t
                    :sort nil
                    :lookup
                    (lambda (selected candidates &rest _)
                      (if-let (found (member selected candidates))
                          (substring (car found) 0 -1)
                        selected)))))

  (defun avy-ctrlf ()
    "Jump to one of the current ctrlf candidates."
    (interactive)
    (avy-with avy-ctrlf
      (let ((avy-background nil)
            (avy-case-fold-search case-fold-search))
        (prog1
            (avy-process
             (avy--regex-candidates (if (eq ctrlf--style 'regexp)
                                        ctrlf--last-input
                                      (regexp-quote ctrlf--last-input))))
          (exit-minibuffer))))))

(use-package helpful
  :ensure t
  :commands (helpful-callable helpful-command helpful-variable helpful-key helpful-symbol)
  :bind (([remap describe-function] . helpful-callable)
         ([remap describe-command]  . helpful-command)
         ([remap describe-variable] . helpful-variable)
         ([remap describe-key]      . helpful-key)
         ([remap describe-symbol]   . helpful-symbol))
  :custom
  (helpful-max-buffers 5))

(use-package undo-fu
  :ensure t
  :bind (("C-z"   . undo-fu-only-undo)
         ("C-S-z" . undo-fu-only-redo))
  :custom
  (undo-limit        67108864)   ; 64mb.
  (undo-strong-limit 100663296)  ; 96mb.
  (undo-outer-limit  1006632960) ; 960mb.
  (undo-fu-ignore-keyboard-quit t))

(use-package undo-fu-session
  :ensure t
  :commands undo-fu-session-global-mode
  :hook (elpaca-after-init . undo-fu-session-global-mode))

(use-package popper
  :ensure t :commands (popper-mode popper-echo-mode)
  :hook ((elpaca-after-init . popper-mode)
         (elpaca-after-init . popper-echo-mode))
  :bind (("C-@"   . popper-toggle)
         ("M-@"   . popper-cycle)
         ("C-M-@" . popper-toggle-type)
         ("C-`"   . popper-kill-latest-popup))
  :custom
  (popper-reference-buffers '("\\*Messages\\*" "\\*Warnings\\*" "\\*grep\\*" "Output\\*$"
                              "\\*Async Shell Command\\*" "^\\*eldoc.\*" "^\\*xref\\*$"
                              "^\\*Org Select\\*$" "^\\*TeX Help\\*$" "\\*Geiser Documentation\\*"
                              "\\*Flycheck errors\\*" compilation-mode "^\\*vterm\\*" vterm-mode
                              "^\\*utop\\*$" embark-collect-mode "\\`\\*Embark[^z-a]*\\'"
                              help-mode helpful-mode))
  (popper-group-function    nil)
  (popper-display-control   nil)
  (popper-echo-lines 1)
  (popper-window-height 20))


(use-package tempel
  :ensure t :commands tempel-complete
  :bind ("C-c t" . tempel-complete)
  :custom
  (tempel-path (locate-user-emacs-file "local/templates.eld"))
  (tempel-user-elements '(tempel-include))
  (tempel-mark nil)
  :config
  (defun tempel-include (elt)
     (when (eq (car-safe elt) 'i)
       (if-let (template (alist-get (cadr elt) (tempel--templates)))
           (cons 'l template)
         (message "Template %s not found" (cadr elt))
         nil))))


(use-package eglot-tempel
  :ensure t :commands (eglot-tempel-mode)
  :hook (elpaca-after-init . eglot-tempel-mode))

(use-package outline-indent
  :ensure t :commands outline-indent-minor-mode
  :hook ((prog-mode . outline-indent-minor-mode)
         (text-mode . outline-indent-minor-mode))
  :bind (("C-c i c" . outline-indent-close-fold)
         ("C-c i o" . outline-indent-open-fold)
         ("C-c i O" . outline-indent-open-fold-rec)
         ("C-c i TAB" . outline-indent-toggle-fold)
         ("C-c i n" . outline-indent-forward-same-level)
         ("C-c i p" . outline-indent-backward-same-level)
         ("C-c i f" . outline-indent-shift-right)
         ("C-c i b" . outline-indent-shift-left)
         ("C-c i SPC" . outline-indent-select))
  :custom
  (outline-indent-ellipsis " ▼"))

(use-package stripspace
  :ensure t :commands stripspace-local-mode
  :hook ((prog-mode . stripspace-local-mode)
         (text-mode . stripspace-local-mode)
         (conf-mode . stripspace-local-mode))
  :custom
  (stripspace-only-if-initially-clean t)
  (stripspace-restore-column t))

(use-feature eglot
  :commands (eglot eglot-rename eglot-format-buffer)
  :custom
  (eglot-ignored-server-capabilities '(:inlayHintProvider)))

(use-package treesit-auto
  :ensure t :commands global-treesit-auto-mode
  :hook (elpaca-after-init . global-treesit-auto-mode)
  :custom
  (treesit-auto-install 'prompt)
  (treesit-auto-add-to-auto-mode-alist 'all))

;; TODO combobulate

(use-package transient :ensure t)

(use-package magit
  :ensure t :commands magit
  :bind (:map vc-prefix-map
              ("P" . magit-push)
              ("f" . magit-file-dispatch)
              ("g" . magit-dispatch)
              ("s" . magit-status)
              ("d" . magit-diff-dwim)
              ("e" . magit-ediff-dwim)
              ("F" . magit-pull))
  :custom
  (magit-diff-refine-hunk           t)
  (magit-define-global-key-bindings nil)
  (magit-save-repository-buffers    nil))

(use-package jinx
  :ensure t :commands jinx-mode
  :hook (text-mode . jinx-mode))

(use-package pdf-tools
  :ensure t :commands pdf-view-mode
  :mode ("\\.pdf\\'" . pdf-view-mode)
  :hook ((pdf-view-mode . (lambda ()
                            (auto-revert-mode +1)
                            (setq-local auto-revert-interval 1)
                            (ctrlf-local-mode -1))))
  :config
  (pdf-loader-install))

(use-package djvu)
(use-package org-noter)

(use-package tex
  :ensure auctex :commands LaTeX-mode
  :mode ("\\.tex\\'" . LaTeX-mode)
  :hook ((LaTeX-mode . prettify-symbols-mode)
         (LaTeX-mode . TeX-fold-mode)
         (LaTeX-mode . eglot-ensure)
         (LaTeX-mode . visual-line-mode)
         (LaTeX-mode . jinx-mode)
         (LaTeX-mode . TeX-source-correlate-mode)
         (latex-mode . prettify-symbols-mode)
         (latex-mode . TeX-fold-mode)
         (latex-mode . eglot-ensure)
         (latex-mode . visual-line-mode)
         (latex-mode . jinx-mode)
         (latex-mode . TeX-source-correlate-mode)
         (TeX-after-compilation-finished-functions . TeX-revert-document-buffer))
  :custom
  (TeX-auto-local             ".auto")
  (TeX-source-correlate-method 'synctex)
  (TeX-auto-save              t)
  (TeX-save-query             nil)
  (TeX-parse-self             t)
  (TeX-show-compilation       nil)
  (TeX-view-program-selection '((output-pdf "PDF Tools")))
  (TeX-view-program-list      '(("PDF Tools" TeX-pdf-tools-sync-view)))
  (TeX-command-extra-options  "-shell-escape")
  (TeX-source-correlate-start-server t)
  (font-latex-fontify-script nil))

(use-package olivetti)

(use-package cdlatex
  :ensure t :commands cdlatex-mode
  :hook
  ((LaTeX-mode . cdlatex-mode)
   (latex-mode . cdlatex-mode)))

(use-package xenops
  :ensure t :commands xenops-mode)
  :hook ((latex-mode . xenops-mode)
         (LaTeX-mode . xenops-mode)))

(use-package visual-fill-column)

(use-package org
  :hook ((org-mode . variable-pitch-mode)
         (org-mode . org-cdlatex-mode)
         (org-mode . visual-line-mode)
         (org-mode . visual-fill-column-mode))
  :bind (("M-o c" . org-capture)
         ("M-o a" . consult-org-agenda)
         ("M-o l" . org-store-link)
         ("M-o e" . org-latex-export-to-pdf)
         ("M-o w" . org-latex-preview)
         :map org-mode-map
         ("C-c C-e" . org-latex-export-to-pdf))
  :custom
  (org-directory "~/txt/org/")
  (org-cite-global-bibliography '("~/txt/common/references.bib"))
  (org-catch-invisible-edits nil)
  (org-special-ctrl-a/e t)
  (org-insert-heading-respect-content t)
  (org-hide-emphasis-markers t)
  (org-pretty-entities t)
  (org-ellipsis "…")
  (org-export-in-background nil)
  (org-confirm-babel-evaluate nil)
  (org-modules '(ol-doi ol-w3m ol-bbdb ol-bibtex ol-docview ol-gnus org-habit ol-info ol-irc ol-mhe ol-rmail ol-eww))
  (org-entities-user '(("vdash" "vdash" t "" "|-" "" "⊢")))
  (org-latex-packages-alist '(("" "\\string~/txt/common/note" t nil)
                              ("" "\\string~/txt/common/mathdef" t nil)))
  (org-export-with-toc nil)
  (org-preview-latex-default-process 'dvisvgm))
(use-package org-contrib)

(use-package org-roam
  :ensure (:type git :host github :repo "org-roam/org-roam" :branch "main")
  :bind (("M-o r" . org-roam-capture)
         ("M-o i" . org-roam-node-insert))
  :config
  (org-roam-db-autosync-mode))

(use-package consult-org-roam
  :bind (("M-o s" . consult-org-roam-search)
         ("M-o f" . consult-org-roam-file-find)
         ("M-o p" . consult-org-roam-backlinks)
         ("M-o n" . consult-org-roam-forward-links))
  :config
  (consult-org-roam-mode)
  :custom
  (consult-org-roam-grep-func #'consult-ripgrep)
  (consult-org-roam-buffer-narrow-key ?r)
  (consult-org-roam-buffer-after-buffers t))

(use-package deft
  :custom
  (deft-directory "~/txt/org/")
  (deft-extensions '("org")))

(use-package citar
  :custom
  (citar-bibliography '("~/txt/common/references.bib"))
  :hook
  (LaTeX-mode . citar-capf-setup)
  (org-mode   . citar-capf-setup))

(use-package citar-embark
  :no-require
  :config (citar-embark-mode))

(use-package citar-org-roam
  :config
  (citar-org-roam-mode)
  :custom
  (citar-org-roam-note-title-template "${author} - ${title}")
  (citar-org-roam-capture-template-key "l"))

(add-hook 'elpaca-after-init-hook
          (lambda ()
            (let ((file (expand-file-name "~/txt/common/txt.el")))
              (when (file-exists-p file)
                (load file)))))

(use-package diredfl
  :ensure t :commands diredfl-mode
  :hook (dired-mode . diredfl-mode))

(use-package transpose-frame
  :ensure t :commands transpose-frame
  :bind (:map window-management-map
              ("t" . transpose-frame)))

(use-package ghostel
  :bind (("C-x t" . ghostel)
         :map ghostel-semi-char-mode-map
         ("C-s"  . consult-line)
         ("C-k"  . my/ghostel-send-C-k-and-kill)
         ("M-p" . (lambda () (interactive) (ghostel-send-key "p" "ctrl")))
         ("M-n" . (lambda () (interactive) (ghostel-send-key "n" "ctrl")))
         :map project-prefix-map
         ("t" . ghostel-project)
         ("T" . ghostel-project-list-buffers))
  :config
  (defun my/ghostel-send-C-k-and-kill ()
    "Send `C-k' to ghostel.
Like normal Emacs `C-k'.  Kill to end of line and put content in kill-ring."
    (interactive)
    (kill-ring-save (point) (line-end-position))
    (ghostel-send-key "k" "ctrl"))

  (add-to-list 'project-switch-commands '(ghostel-project "Ghostel") t)
  (add-to-list 'project-switch-commands '(ghostel-project-list-buffers "Ghostel buffers") t)
  (add-to-list 'ghostel-eval-cmds '("magit-status-setup-buffer" magit-status-setup-buffer)))

(use-package vterm
  :ensure t :commands vterm
  :bind (:map vterm-mode-map
              ("C-q" . vterm-send-next-key))
  :hook (vterm-mode . (lambda ()
                        (ctrlf-local-mode -1)
                        (setq-local kill-buffer-query-functions nil)))
  :config
  (unbind-keys ("C-@" "M-@" "C-M-@" "C-`") vterm-mode-map))

(use-package agent-shell
  :ensure t
  :bind (:map agent-shell-mode-map
              ("RET" . newline)
              ("C-c C-c" . shell-maker-submit)
              ("C-c C-k" . agent-shell-interrupt))
  :config
  (defun my/agent-shell-dot-subdir (subdir)
    (let* ((cwd (string-remove-suffix "/" (agent-shell-cwd)))
           (sanitized (replace-regexp-in-string "/" "-" (string-remove-prefix "/" cwd))))
      (expand-file-name subdir (locate-user-emacs-file (concat "agent-shell/" sanitized)))))

  (setopt agent-shell-dot-subdir-function #'my/agent-shell-dot-subdir))

(use-package agent-shell-sidebar
  :after agent-shell
  :ensure (:type git :host github :repo "cmacrae/agent-shell-sidebar"))

(use-package latex-to-svg-backend)

(use-package agent-shell-math-renderer
  :after agent-shell
  :hook (agent-shell-mode . agent-shell-math-renderer-mode)
  :config
  (add-hook 'enable-theme-functions  #'agent-shell-math-renderer-on-appearance-change)
  (add-hook 'after-setting-font-hook #'agent-shell-math-renderer-on-appearance-change))

(use-package meta-agent-shell
  :ensure (:type git :host github :repo "ElleNajt/meta-agent-shell"))

(use-package tuareg
  :ensure t
  :hook
  (tuareg-mode . eglot-ensure)
  (tuareg-mode . utop-minor-mode)
  (tuareg-mode . (lambda () (setq-local compile-command "dune build --profile release")))
  (tuareg-menhir-mode . tuareg-compile-setup)
  :custom
  (tuareg-opam-insinuate t)
  :config
  (tuareg-opam-update-env (tuareg-opam-current-compiler)))

(use-package utop
  :ensure t :commands utop-minor-mode :defer t
  :custom
  (utop-command "opam exec -- dune utop . -- -emacs"))

(use-package dune
  :ensure t :commands dune-mode
  :hook (dune-mode . dune-format-on-save-mode))

(use-feature cc-mode
  :hook (cc-mode . eglot-ensure)
  :custom
  (c-default-style "linux")
  (c-basic-offset  2)
  (c-offsets-alist '((innamespace . 0))))

(use-package nael
  :hook (nael-mode . eglot-ensure))


(use-package company-coq
  :after proof-general
  :hook ((coq-mode . (lambda ()
                       (dolist (backend #'(company-coq-choices-backend company-coq-master-backend))
                         (add-to-list 'completion-at-point-functions
                                      (cape-company-to-capf backend))))))
  :custom
  (company-coq-disabled-features '(company company-defaults))
  (company-coq--doc-buffer "company-coq-doc"))

(use-package proof-general
  :hook (coq-mode .  company-coq-mode)
  :custom
  (proof-splash-enable        nil)
  (coq-compile-before-require t)
  (overlay-arrow-string       "")
  (proof-auto-raise-buffers   nil)
  (proof-three-window-enable  nil)
  (proof-three-window-mode-policy 'vertical))

(use-package agda2-mode
  :ensure (:type git :host github :repo "agda/agda" :ref "release-2.6.4.3-r2" :files ("src/data/emacs-mode/*.el")))

(use-package markdown-mode)

(use-package rustic
  :custom
  (rustic-lsp-client 'eglot)
  (rustic-format-on-save nil)
  (rustic-cargo-use-last-stored-arguments t))

(use-package paredit
  :hook ((emacs-lisp-mode lisp-mode scheme-mode) . paredit-mode)
  :config
  (require 'eldoc)
  (eldoc-add-command 'paredit-close-round))

(use-package geiser
  :hook ((scheme-mode . geiser-mode))
  :custom
  (geiser-active-implementations    '(chez))
  (geiser-autodoc-identifier-format "%s → %s"))

(use-package geiser-chez)

;; Local variables:
;; byte-compile-warnings: (not obsolete free-vars)
;; End:

;;; post-init.el ends here
