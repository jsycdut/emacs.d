(use-package company
  :ensure t
  :hook (prog-mode . company-mode)
  :bind (:map company-active-map
              ("C-n" . company-select-next)
              ("C-p" . company-select-previous))
  :config
  (setq company-idle-delay 0
        company-minimum-prefix-length 1)
  ;; eglot managed buffer 中合并 LSP 补全与 dabbrev-code
  ;; 解决 ruby-lsp 不返回 puts/print 等 Kernel 方法时的 fallback 问题
  (add-hook 'eglot-managed-mode-hook
            (lambda ()
              (setq-local company-backends
                          '((company-capf :with company-dabbrev-code))))))

;; yasnippet 提供 snippet 展开能力
;; eglot 返回的函数补全携带 LSP snippet（如 foo($1, $2)$0），需要 yasnippet 激活才能展开
(use-package yasnippet
  :ensure t
  :hook (prog-mode . yas-minor-mode))

(provide 'init-completions)
