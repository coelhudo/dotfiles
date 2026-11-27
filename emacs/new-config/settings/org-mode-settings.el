(use-package org-roam
  :ensure t
  :custom
  (org-roam-directory "~/dev/org_roam_notes")
  (org-roam-completion-everywhere t)
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert)
         :map org-roam-dailies-map
         ("Y" . org-roam-dailies-capture-yesterday)
         ("T" . org-roam-dailies-capture-tomorrow))
  :bind-keymap
  ("C-c n d" . org-roam-dailies-map)
  :config
  (require 'org-roam-dailies)
  (org-roam-db-autosync-enable))

(use-package verb
  :ensure t)

(use-package org
  :ensure t
  :init
  (add-hook 'org-mode-hook 'turn-on-auto-fill)
  (add-hook 'org-mode-hook #'(lambda ()(setq fill-column 90)))
  :config
  (setq org-image-actual-width nil)
  (setq org-hide-emphasis-markers t)
  (define-key org-mode-map (kbd "C-c C-r") verb-command-map)
  :bind (("C-c l" . org-store-link)
         ("C-c a" . org-agenda)
         ("C-c c" . org-capture)
         ("C-c b" . org-switchb))
  :custom-face
  (org-level-1 ((t (:inherit default :foreground "#FD971F" :height 1.1))))
  (org-level-2 ((t (:inherit default :foreground "#A6E22E" :height 1.1))))
  (org-level-3 ((t (:inherit default :foreground "#66D9EF" :height 1.1))))
  (org-level-4 ((t (:inherit default :foreground "#E6DB74" :height 1.1)))))

(provide 'org-mode-settings)
