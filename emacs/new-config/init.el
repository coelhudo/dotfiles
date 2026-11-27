;; disable some of the UI
(setq inhibit-startup-message t)
(tool-bar-mode -1)
;; remember closed files
(recentf-mode 1)
;; minibuffer
(setq history-length 25)
(savehist-mode 1)
;; remember cursor of opened file
(save-place-mode 1)
;; refresh buffer
(global-auto-revert-mode 1)
;; refresh non file buffers
(setq global-auto-revert-non-file-buffers t)
(setq confirm-kill-emacs 'yes-or-no-p)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(electric-indent-mode nil)
 '(electric-pair-mode t)
 '(elfeed-feeds
   '("http://googletesting.blogspot.com/feeds/posts/default" "http://prog21.dadgum.com/atom.xml" "http://blog.stackoverflow.com/feed/" "http://ruben.verborgh.org/blog/latest.xml" "http://feeds.arstechnica.com/arstechnica/everything" "http://www.syfy.com/tags/bad-astronomy/feed" "http://feeds.feedburner.com/englishrussia/GrPQ" "https://fs.blog/feed/" "http://shareable.net/blog/feed" "http://www.computerworld.com/category/cloud-computing/index.rss" "https://python.libhunt.com/newsletter/feed" "http://www.inovacaotecnologica.com.br/boletim/rss.xml" "http://blog.knatten.org/feed/" "http://herbsutter.wordpress.com/feed/" "http://www.justsoftwaresolutions.co.uk/index.rss" "http://alfps.wordpress.com/feed/" "http://bloglitb.blogspot.com/feeds/posts/default?alt=rss" "http://sandordargo.com///feed.xml" "http://feeds2.feedburner.com/CppTruths" "http://groups.google.com.br/group/comp.lang.c++.moderated/feed/rss_v2_0_topics.xml" "http://planet.mozilla.org/rss20.xml" "https://karthinks.com/software/index.xml" "https://www.abortretry.fail/feed" "https://www.hillelwayne.com/index.xml" "https://blog.m-ou.se/index.xml" "http://jvns.ca/atom.xml" "https://taggart-tech.com/atom.xml" "https://news.itsfoss.com/latest/rss/" "https://twobithistory.org/feed.xml" "http://thewalrus.ca/feed/" "https://iffybooks.net/feed/" "https://solarpunkanarchists.com/feed/" "https://pluralistic.net/feed/" "https://www.wheresyoured.at/rss/" "https://alxd.org/feeds/all.atom.xml" "http://macanudoliniers.blogspot.com/feeds/posts/default" "http://mikejacobsen.tumblr.com/rss" "http://mrhipp.blogspot.com/feeds/posts/default" "http://www.tiagonepomuceno.com.br/wp/?feed=rss2" "http://feeds.feedburner.com/wulffmorgenthaler" "http://feeds.feedburner.com/Pidjin" "http://feeds.feedburner.com/SpaceAvalanche" "http://feeds.feedburner.com/uclick/calvinandhobbes" "http://www.willtirando.com.br/rss/" "http://feeds.feedburner.com/AbstruseGoose" "http://www.amazingsuperpowers.com/category/comics/feed/" "http://www.smbc-comics.com/rss.php" "http://feeds.feedburner.com/buttersafe" "http://www.savagechickens.com/feed" "http://www.boatcrime.com/category/comix/feed/" "http://www.umsabadoqualquer.com/feed/" "http://www.brawlinthefamily.com/?feed=rss2" "http://www.xkcd.com/rss.xml" "http://vidaeobrademimmesmo.blogspot.com/feeds/posts/default" "http://feeds.feedburner.com/SpikedMath" "http://feeds.feedburner.com/Explosm" "http://br-linux.org/linux/node/feed" "http://www.hackaday.com/rss.xml" "https://lwn.net/headlines/rss" "https://ploum.net/atom_en.xml" "http://jeremykun.wordpress.com/feed/" "http://lambda-the-ultimate.org/rss.xml" "http://feeds.feedburner.com/codinghorror" "http://www.brendangregg.com/blog/rss.xml" "http://www.masteringemacs.org/feed/" "https://explained-from-first-principles.com/feed.xml" "https://www.eff.org/rss/updates.xml" "http://slackblogs.blogspot.com/feeds/posts/default" "tasks.org_archive"))
 '(package-archives
   '(("elpa" . "https://elpa.gnu.org/packages/")
     ("org-contrib" . "https://elpa.nongnu.org/nongnu/")
     ("melpa" . "http://melpa.org/packages/")))
 '(package-selected-packages
   '(eldoc erc faceup flymake idlwave jsonrpc org project python soap-client tramp use-package verilog-mode xref org-roam elfeed cmake-mode web-mode org-mode verb flycheck pet which-key nerd-icons-corfu nerd-icons tempel eglot orderless expand-region marginalia monokai-theme solarized-theme vertico cape magit transient)))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

;; theme and font
(load-theme 'monokai t)

(add-to-list 'default-frame-alist
             '(font . "Cascadia Mono-11"))
(set-face-attribute 'mode-line nil :font "Cascadia Mono-10")
(when (member "Symbola" (font-family-list))
  (set-fontset-font t 'unicode "Symbola" nil 'prepend))

;; package management
(package-install-selected-packages)

;; enable magit and its sub-packages
(use-package magit
  :ensure t)
(use-package magit-status)
(use-package magit-extras)
(use-package magit-ediff)

;; enable which-key
(use-package which-key
  :diminish
  :ensure t
  :config (which-key-mode 1))

;; load modules
(require 'org-mode-settings)
(require 'code-agnostic-configuration)
(require 'code-configuration)
