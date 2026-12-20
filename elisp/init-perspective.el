;; 工作区隔离（perspective + persp-projectile）
;; 不同项目使用独立的 perspective，Buffer 完全隔离，切换项目互不干扰

(use-package perspective
  :ensure t
  :init
  ;; 不绑定前缀键（快捷键由你自己绑定），只关闭 Emacs 28+ 的警告
  (setq persp-suppress-no-prefix-key-warning t)
  ;; perspective 状态持久化文件
  (setq persp-state-default-file
        (expand-file-name ".perspective-state" user-emacs-directory))
  :config
  ;; 启用 persp-mode（它会自动把 switch-to-buffer 的 read-buffer-function
  ;; 换成 perspective 过滤版，所以 C-x b / SPC b B 默认就只显示当前 persp 的 buffer）
  (persp-mode 1)
  ;; 退出 Emacs 时保存 perspective 状态
  (add-hook 'kill-emacs-hook #'persp-state-save))

;; 让 consult-buffer 默认也只显示当前 perspective 下的 buffer
(with-eval-after-load 'consult
  (defvar my/consult-source-persp-buffer
    `(:name     "Buffer"
      :narrow   ?b
      :category buffer
      :face     consult-buffer
      :history  buffer-name-history
      :state    ,#'consult--buffer-state
      :default  t
      :items
      ,(lambda ()
         (consult--buffer-query
          :sort 'visibility
          :predicate (lambda (buf)
                       (if (bound-and-true-p persp-mode)
                           (persp-is-current-buffer buf t) ; t=含全局 buffer（*Messages* 等）
                         t))
          :as #'consult--buffer-pair)))
    "consult-buffer 的 buffer source，只显示当前 perspective 下的 buffer。")
  ;; 用上面的过滤版替换 consult 默认的全量 buffer source
  (setq consult-buffer-sources
        (mapcar (lambda (src)
                  (if (eq src 'consult-source-buffer)
                      'my/consult-source-persp-buffer
                    src))
                consult-buffer-sources)))

;; 结合 projectile：切换项目时自动创建/切换到对应 perspective
(use-package persp-projectile
  :ensure t
  :after (perspective projectile))

(provide 'init-perspective)
