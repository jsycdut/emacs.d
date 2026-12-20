;;视觉行模式，即软换行，一行内容超过了buffer宽度自动折到下一行
(visual-line-mode t)

;; 不要滚动条
(scroll-bar-mode -1)

;; 不要工具栏
(tool-bar-mode -1)

;; 不要启动欢迎页信息
(setq inhibit-startup-screen t)

;;展示行号
(global-display-line-numbers-mode t)

;;默认最大化窗口
(toggle-frame-maximized)
(add-to-list 'default-frame-alist '(fullscreen . maximized))

;; 设置默认字体为更纱黑体(https://picaq.github.io/sarasa/)
;; 140 代表 14pt (单位是 1/10 pt)
(set-face-attribute 'default nil :font "Sarasa Mono SC" :height 160)
;; 对于汉字，使用Sarasa Mono SC
(set-fontset-font t 'han (font-spec :family "Sarasa Mono SC"))

;; tab宽度
(setq-default tab-width 2)


;;高亮当前行
(global-hl-line-mode t)
;; 设置一下半透明
;;(set-frame-parameter (selected-frame) 'alpha '(100 . 70))

;;主题
;;(use-package 'monokai-theme :ensure t)
;; 亮色主题
;;(load-theme 'doom-oksolar-light 1)
;; 暗色主题
;;(load-theme 'doom-solarized-dark 1)
																				;(use-package base16-theme
																				;  :ensure t
																				;  :config
																				;  (load-theme 'base16-default-dark t))
(load-theme 'ef-day :no-confirm)
;; 高亮展示括号匹配
(show-paren-mode t)

;; 括号编辑自动配对
(electric-pair-mode t)
;; 没有将{}作为匹配字符，这里加上去
(add-hook 'prog-mode-hook
          (lambda ()
            (setq-local electric-pair-pairs
                        (append electric-pair-pairs
                                '((?\{ . ?\}))))))

;; emacs图标美化
(use-package nerd-icons
  :custom
  ;; The Nerd Font you want to use in GUI
  ;; "Symbols Nerd Font Mono" is the default and is recommended
  ;; but you can use any other Nerd Font if you want
  (nerd-icons-font-family "Symbols Nerd Font Mono")
  )

;; 美化dired图标，自带的也比较糊
(use-package nerd-icons-dired
  :hook
  (dired-mode . nerd-icons-dired-mode))


;; treemacs图标美化，treemacs自带的图标有点糊
;;(require 'treemacs-nerd-icons)
;;(treemacs-nerd-icons-config)
;; 美化treemacs图标
(use-package treemacs-nerd-icons
  :config
  (treemacs-nerd-icons-config))

(use-package tab-line-nerd-icons
  :ensure t
  :config
  (tab-line-nerd-icons-global-mode)
  )

;; 启动frame级别的tab
(tab-bar-mode t)

;; 启动多个文件缓冲区级别的tab
(global-tab-line-mode -1)

(setq tab-bar-tab-hints t)
(setq tab-bar-new-tab-choice "*scratch*")

;; 不展示titlebar里面的proxy icon，这个icon目前不能随着文件类型变化
(setq ns-use-proxy-icon nil)
;; title bar文件名展示完全的路径
(setq frame-title-format
      '((:eval (if (buffer-file-name)
                   (abbreviate-file-name (buffer-file-name))
                 "%b"))
        " - Emacs"))


(provide 'init-ui)
