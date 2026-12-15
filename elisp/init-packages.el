;; 包管理，设置为子龙山人的配置
;; 代理，直连外网配置
(setq url-proxy-services
      '(("http" . "localhost:8118")
				("https" . "localhost:8118")))
(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("marmalade" . "http://marmalade-repo.org/packages/")
                         ("elpa" . "https://elpa.gnu.org/packages/")
												 ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

;; 删除内置包列表中的org，因为该版本比较旧，会导致无法安装新版本
(assq-delete-all 'org package--builtins)
(assq-delete-all 'org package--builtin-versions)

;; 刷新包内容
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

;; 重启emacs
(use-package restart-emacs
  :ensure t)  

(use-package savehist
  :ensure nil
  :hook (after-init . savehist-mode)
  :init (setq enable-recursive-minibuffers t ; Allow commands in minibuffers
              history-length 1000
              savehist-additional-variables '(mark-ring
                                              global-mark-ring
                                              search-ring
                                              regexp-search-ring
                                              extended-command-history)
              savehist-autosave-interval 300)
  )

(use-package saveplace
  :ensure nil
  :hook (after-init . save-place-mode))


(use-package simple
  :ensure nil
  :hook (after-init . size-indication-mode)
  :init
  (progn
    (setq column-number-mode t)
    ))

;;modeline上显示我的所有的按键和执行的命令
;;(package-install 'keycast)
;;(add-to-list 'global-mode-string '("" keycast-mode-line))
;;(keycast-mode t)
(use-package keycast
  :ensure t
  :commands (+toggle-keycast +toggle-keycast-log)
  :config
  (defun +toggle-keycast()
    (interactive)
    (if (member '("" keycast-mode-line " ") global-mode-string)
        (progn (setq global-mode-string (delete '("" keycast-mode-line " ") global-mode-string))
               (remove-hook 'pre-command-hook 'keycast--update)
               (message "Keycast OFF"))
      (add-to-list 'global-mode-string '("" keycast-mode-line " "))
      (add-hook 'pre-command-hook 'keycast--update t)
      (message "Keycast ON")))
  ;; 在独立 buffer 中记录所有按键和命令历史
  (defun +toggle-keycast-log ()
    "切换 keycast-log-mode，在 *keycast* buffer 中记录所有按键和命令。"
    (interactive)
    (if keycast-log-mode
        (progn
          (keycast-log-mode -1)
          (message "Keycast log OFF"))
      (keycast-log-mode 1)
      (display-buffer (keycast-log-mode--buffer))
      (message "Keycast log ON，查看 *keycast* buffer"))))


;; 这里的执行顺序非常重要，doom-modeline-mode 的激活时机一定要在设置global-mode-string 之后‘
(use-package doom-modeline
  :ensure t

  :init
  (doom-modeline-mode t))

;; keycast包，记录按键信息展示在bar中
;;(use-package keycast :ensure t)
;;(keycast-mode-line-mode t)

;;垂直展示补全等信息，比横向的好看些，而且结合marginalia
(use-package vertico :ensure t)
(vertico-mode t)

;; 支持模糊搜索，不用管多个单词的命令的顺序
;; orderless 允许任意位置、任意顺序匹配，解决默认 basic 样式只能从头匹配导致 consult-line 输入后候选列表为空的问题
;; basic 保留作兜底，确保 M-x 等场景正常工作
(use-package orderless :ensure t)
(setq completion-styles '(orderless basic))

;; 解释候选项
(use-package marginalia
  :ensure t
  :config (marginalia-mode t))

;; 增强插件
(use-package embark :ensure t)
(global-set-key (kbd "C-;") 'embark-act)
(setq prefix-help-command 'embark-prefix-help-command)
;; consult是一个优秀的导航框架
(use-package consult
  :ensure t
  :config
  ;; 核心：告诉 Xref 使用 consult 界面来展示结果
  (setq xref-show-xrefs-function #'consult-xref
        xref-show-definitions-function #'consult-xref)
  ;; consult-imenu 类型窄化配置，在 consult-imenu 中输入窄化前缀+空格可过滤指定类型
  ;; 例如 "m " 只显示 Method，"c " 只显示 Class
  ;; 注意：此配置依赖 imenu 产生嵌套分类结构，java-ts-mode 满足条件
  ;; python-ts-mode 产生平铺列表（名字带 (def)/(class) 后缀），不支持此窄化，直接输入 def/class 过滤即可
  (setq consult-imenu-config
        '((java-ts-mode :types ((?c "Class"       font-lock-type-face)
                                (?i "Interface"   font-lock-type-face)
                                (?e "Enum"        font-lock-type-face)
                                (?m "Method"      font-lock-function-name-face)
                                (?C "Constructor" font-lock-function-name-face)
                                (?f "Field"       font-lock-variable-name-face)))
          (python-ts-mode :types ((?c "Class"    font-lock-type-face)
                                  (?f "Function" font-lock-function-name-face)
                                  (?v "Variable" font-lock-variable-name-face))))))
(use-package embark-consult :ensure t)
(global-set-key (kbd "C-s") 'consult-line)
(global-set-key (kbd "M-s i") 'consult-imenu)

(use-package doom-themes
  :ensure t)

;; which-key插件用于在你按下某个快捷键的一部分的时候，弹窗提示你后面还有可选项
(use-package which-key
  :ensure t
  :init (which-key-mode)
  :config (setq which-key-idle-delay 0.1))

(use-package wgrep
	:ensure t
	:config
	(setq wgrep-auto-save-buffer t)
	)
(eval-after-load 'consult
  '(eval-after-load 'embark
     '(progn
				(require 'embark-consult)
				(add-hook 'embark-collect-mode-hook #'consult-preview-at-point-mode))))

;; 批量替换 先调用consult-ripgrep，输入要查询的内容， 然后执行C-c C-e
;; 在跳出来的buffer中，使用query-replace-regexp命令，之后分别填入要被替换的值，替换之后的目标值，替换掉之后，使用C-c C-c保存
;; 普通搜索C-s出来的结果，也可以这么操作
(define-key minibuffer-local-map (kbd "C-c C-e") 'embark-export-write)
(defun embark-export-write ()
  "Export the current vertico results to a writable buffer if possible.
Supports exporting consult-grep to wgrep, file to wdeired, and consult-location to occur-edit"
  (interactive)
  (require 'embark)
  (require 'wgrep)
  (pcase-let ((`(,type . ,candidates)
               (run-hook-with-args-until-success 'embark-candidate-collectors)))
    (pcase type
      ('consult-grep (let ((embark-after-export-hook #'wgrep-change-to-wgrep-mode))
                       (embark-export)))
      ('file (let ((embark-after-export-hook #'wdired-change-to-wdired-mode))
               (embark-export)))
      ('consult-location (let ((embark-after-export-hook #'occur-edit-mode))
                           (embark-export)))
      (x (user-error "embark category %S doesn't support writable export" x)))))

;; 自定义函数，支持使用macos的open打开Finder展示文件
(defun consult-directory-externally (file)
  "Open FILE's directory externally using the default application on macOS."
  (interactive "fOpen directory externally: ")
  (call-process "open" nil 0 nil
                (file-name-directory (expand-file-name file))))
;; 在embark增加一个快捷键E，在Finder中打开选中的文件
(with-eval-after-load "embark"
  (define-key embark-file-map (kbd "E") #'consult-directory-externally))
;;;打开当前文件的目录
(defun my-open-current-directory ()
  "打开当前文件的目录"
  (interactive)
  (consult-directory-externally default-directory))

;; 使用fd来搜索文件，使用命令consult-locate，然后输入你的文件名以及路径
;; 在搜索结果中，可以继续添加#内容进行继续的过滤
;; 接着使用embark来使用系统内置应用程序将其打开 (C-; x)
;; 注意embark的翻页，可以在弹出buffer之后，使用C-h将其变为可以使用C-n C-p C-v M-v之类的普通buffer
(setq consult-locate-args "fd")


(eval-after-load 'consult
  (progn
    (setq
     consult-narrow-key "<"
     consult-line-numbers-widen t
     consult-async-min-input 2
     consult-async-refresh-delay  0.15
     consult-async-input-throttle 0.2
     consult-async-input-debounce 0.1)
    ))

;; 使用拼音搜索
;;(use-package pyim :ensure t)

;;(defun eh-orderless-regexp (orig_func component)
;;(let ((result (funcall orig_func component)))
;;  (pyim-cregexp-build result)))


;;(defun toggle-chinese-search ()
;;  (interactive)
;;  (if (not (advice-member-p #'eh-orderless-regexp 'orderless-regexp))
;;      (advice-add 'orderless-regexp :around #'eh-orderless-regexp)
;;    (advice-remove 'orderless-regexp #'eh-orderless-regexp)))
;;
;;(defun disable-py-search (&optional args)
;;  (if (advice-member-p #'eh-orderless-regexp 'orderless-regexp)
;;      (advice-remove 'orderless-regexp #'eh-orderless-regexp)))

;; (advice-add 'exit-minibuffer :after #'disable-py-search)
;;(add-hook 'minibuffer-exit-hook 'disable-py-search)

;;(global-set-key (kbd "s-p") 'toggle-chinese-search)


(use-package benchmark-init
  :ensure t
  :demand t
  :config
  (add-hook 'after-init-hook 'benchmark-init/deactivate))
(provide 'init-packages)


