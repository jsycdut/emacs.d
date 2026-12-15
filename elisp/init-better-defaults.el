;; emacs图形化设置的内容，分发到custom.el去
(setq custom-file (expand-file-name "~/.emacs.d/custom.el"))
(load custom-file 'no-error 'no-message)

;; 不要自动备份文件
(setq make-backup-files nil)

;;最近文件, buffer之类的东西
(require 'recentf)
(recentf-mode 1)
(setq recentf-max-menu-item 10)

;; 自动加载外部修改过的文件
(global-auto-revert-mode t)

;; tab宽度
(setq tab-width 2)

;; 关闭自动保存文件
(setq auto-save-default nil)

;; 关闭错误声音
(setq ring-bell-function 'ignore)

;; 自动保存
(setq auto-save-timeout 5);; 空闲5秒后自动保存
(setq auto-save-interval 20);; 20个字符自动保存一次

;; yes-or-no别名改为y-n
(fset 'yes-or-no-p 'y-or-n-p)

;; 选中当前内容后可以删除之
(delete-selection-mode t)

;; 自动加载外部修改过的文件
(global-auto-revert-mode)

;; 使gui启动的emacs能够用到shell中的PATH变量，否则很多需要执行的shell命令会找不到对应的命令
(use-package exec-path-from-shell
  :ensure t
  :config
  (when (memq window-system '(mac ns x))
    (exec-path-from-shell-initialize)))

;; 更强的终端模拟器，我需要它+tmux
;; https://github.com/akermu/emacs-libvterm readme中写了shell eshell ansi-term和vterm的区别
;; 学习下这些区别
(use-package vterm
  :ensure t)

;; 把数据压缩成一行
(defun my/compress-to-single-line (beg end)
  "把选中区域的数据压缩成一行，如果你压json需要自己保证json的有效性"
  (interactive "r")
  (if (use-region-p)
      (save-excursion
        (save-restriction
          (narrow-to-region beg end)
          (goto-char (point-min))
          (while (re-search-forward "[ \t\n\r]+" nil t)
            (replace-match ""))))
    (print "这个函数是给选中文本区域后使用的，你需要选中一段文本后才能使用")))

(provide 'init-better-defaults)
