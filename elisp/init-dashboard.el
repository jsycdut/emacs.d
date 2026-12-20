;; 启动页 dashboard：展示 projectile 项目、org agenda、书签
(use-package dashboard
  :ensure t
  :after (projectile persp-projectile)
  :config
  ;; 展示顺序：项目 → agenda → 书签（不显示最近文件/寄存器）
  (setq dashboard-items '((projects  . 5)
                          (agenda    . 5)
                          (bookmarks . 3)))
  ;; 项目列表数据来自 projectile
  (setq dashboard-projects-backend 'projectile)
  ;; 点击项目时用 persp-projectile 切换，保持工作区隔离
  (setq dashboard-projects-switch-function 'projectile-persp-switch-project)
  ;; 图标复用现有的 nerd-icons
  (setq dashboard-icon-type 'nerd-icons
        dashboard-display-icons-p t)
  ;; 居中 + banner
  (setq dashboard-center-content t
        dashboard-startup-banner 'logo)
  ;; 启动时打开 dashboard
  (dashboard-setup-startup-hook))

(provide 'init-dashboard)
