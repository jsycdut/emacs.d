;; agent-shell：把 AI agent 带进 Emacs，使用熟悉的 buffer 和按键，无需终端模拟。
;; 由 ACP（Agent Client Protocol）驱动，依赖 acp.el 和 shell-maker（:ensure t 会自动安装）。
(use-package agent-shell
  :ensure t)

;; 启动方式：
;;   M-x agent-shell          选择并启动/复用已安装的 agent（如 opencode、claude、gemini 等）
;;   C-u M-x agent-shell      强制新开一个 agent shell 会话
;;   M-x jsy/agent-shell-in-project   在项目根目录启动（见下方定义）
;;
;; 如果你的 agent CLI 不在 exec-path 里（例如 opencode 装在 ~/.opencode/bin），在下面补一行：
;;   (add-to-list 'exec-path "~/.opencode/bin/")

;; 无论光标位于项目多深的子目录，都在项目根目录启动 agent-shell
(defun jsy/agent-shell-in-project ()
  "在项目根目录启动 agent-shell。
先把 `default-directory' 定位到 `projectile-project-root'（项目根目录）；
若当前不在任何项目中，则回退到当前目录。"
  (interactive)
  (let ((default-directory
          (or (and (fboundp 'projectile-project-root)
                   (projectile-project-root))
              default-directory)))
    (call-interactively #'agent-shell)))

(provide 'init-agent-shell)
