(use-package auctex
	:ensure t
	:defer t
	:custom
	(TeX-engine 'xetex)
	:hook
	(LaTeX-mode . (lambda ()
									(add-hook 'after-save-hook (lambda () 
																							 (TeX-command-sequence '("LaTeX") t)) nil t))))
(provide 'init-latex)
