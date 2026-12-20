;; jsy's emacs configuration since 202603
;;                                                                _             
;;                                                               | |            
;;   ___ _ __ ___   __ _  ___ ___    _____   _____ _ __ _   _  __| | __ _ _   _ 
;;  / _ \ '_ ` _ \ / _` |/ __/ __|  / _ \ \ / / _ \ '__| | | |/ _` |/ _` | | | |
;; |  __/ | | | | | (_| | (__\__ \ |  __/\ V /  __/ |  | |_| | (_| | (_| | |_| |
;;  \___|_| |_| |_|\__,_|\___|___/  \___| \_/ \___|_|   \__, |\__,_|\__,_|\__, |
;;                                                       __/ |             __/ |
;;                                                      |___/             |___/ 
;;
;; 所有的配置都可以写在init.el中
;; 但是这样会导致init.el很臃肿
;; 此处按照功能维度把配置分散到不同文件中，在这里统一加载
;; 将配置文件放入加载路径中
(add-to-list 'load-path "~/.emacs.d/elisp")
;; 告诉emacs哪些地方可以找到可执行文件，emacs中很多地方需要执行可执行文件
;; 需要手动告诉emacs
(add-to-list 'exec-path "/opt/homebrew/bin/")
(add-to-list 'exec-path "/Users/pg/go/bin/")
(add-to-list 'exec-path "/Users/pg/.local/bin/")
(add-to-list 'exec-path "/opt/homebrew/Cellar/pyright/1.1.408/libexec/bin/")
(add-to-list 'exec-path "/Users/pg/.rbenv/shims/")
(setenv "PATH" (concat "/Users/pg/.rbenv/shims:" (getenv "PATH")))

;; 加载插件包 
(require 'init-packages)
;; 加载UI配置
(require 'init-ui)
;; 加载emacs内置功能增强
(require 'init-better-defaults)
;; 加载自动补全配置
(require 'init-completions)
;; 加载按键映射
(require 'init-keybindings)
;; 加载org配置
(require 'init-org)
;; 加载latex配置
(require 'init-latex)
;; 加载evil配置
(require 'init-evil)
;; 加载ide配置，把emacs搞成一个ide
(require 'init-ide)
;; 加载项目管理配置（projectile）
(require 'init-projectile)
;; 加载工作区隔离配置（perspective + persp-projectile）
(require 'init-perspective)
;; 加载启动 dashboard（展示 projectile 项目/agenda/书签）
(require 'init-dashboard)
;; 加载内置 project.el 的项目管理配置（暂未启用，需要自己写 elisp）
;;(require 'init-project)
;; 加载treemacs
(require 'init-treemacs)
;; leetcode配置
(require 'init-leetcode)
;; agent-shell配置（AI agent）
(require 'init-agent-shell)
