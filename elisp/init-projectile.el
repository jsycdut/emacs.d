;; 项目管理（projectile）：以项目为单位查找文件、搜索文本、快速切换项目
(use-package projectile
  :ensure t
  :config
  ;; 启用 projectile 全局模式
  (projectile-mode)
  ;; 让内置 project.el 复用 projectile 的项目识别，eglot/xref/flymake 依赖它
  (add-hook 'project-find-functions #'project-projectile)
  ;; 补全交给 vertico/orderless，projectile 用 completing-read 即可
  (setq projectile-completion-system 'auto)
  ;; 项目内文本搜索默认用 ripgrep（需已安装 rg）
  (setq projectile-search-use-ripgrep t)
  ;; 忽略的目录，避免索引 node_modules 等
  (setq projectile-globally-ignored-directories
        (append '(".git" "node_modules" ".venv" "vendor" "target" "build")
                projectile-globally-ignored-directories)))

;; Rails 项目增强（仅 Rails 项目生效）
(use-package projectile-rails
  :ensure t
  :after projectile
  :config
  (projectile-rails-global-mode))

(provide 'init-projectile)
