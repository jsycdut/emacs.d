(use-package org
  :ensure t
  :pin elpa
  :bind(("C-c a" . org-agenda)
				("C-c c" . org-capture))
  :config
  (setq org-log-done t)
  (setq org-log-into-drawer t)
  ;; org-tempo使得可以使用<s之类的代码snippets唤出预定义的代码片段，减少输入量
  (require 'org-tempo)
  (setq org-agenda-files '("~/workspace/projects/org/"))
	(setq org-agenda-log-mode-items'(clock closed state))
	;;(setq org-agenda-log-mode-add-notes nil)
  ;; keywords基础格式是(关键字(快捷键 进入此状态动作/离开此状态动作))， |符号后面的是终态
  ;; !符号会记录时间戳 @符号会弹出笔记备注
  (setq org-todo-keywords
				'((sequence "BUG(b!)" "|" "FIXED(f!)")
					(sequence "TODO(t!)" "SOMEDAY(s)" "DOING(D)" "|" "DONE(d!)" "CANCELED(c @/!)")
					(sequence "REVIEW(r!)" "REVIEWING(R!)" "|" "DONE(d!)")
					))
  ;; agenda命令展示的默认视图
  (setq org-agenda-span 'week)
  ;; 自定义org-agenda之后的可选命令
	;; (setq org-agenda-custom-commands
  ;;  '((键位 描述 类型 搜索词 [特定配置] [导出文件])))
	;; 类型部分可选 agenda: 显示带时间戳、SCHEDULED、DEADLINE的日程日历
	;; todo：匹配特定的TODO状态词，如"TODO"或者"REVIEW"
	;; tags: 匹配特定的属性或者标签，如 "+PYTHON"
	;; tags-todo: 只匹配未完成(如TODO)状态的标签
	;; 参考 https://orgmode.org/worg/org-tutorials/org-custom-agenda-commands.html
  (setq org-agenda-custom-commands
				'(("w" . "按优先级筛选任务")
					("wa" "重要且紧急的任务" tags-todo "+PRIORITY=\"A\"")
					;; -weekly前面的-是排除的意思，+PRIORITY前面的+是要求满足的意思，简单用布尔理解: - is not， + is and
					("wb" "重要且不紧急的任务" tags-todo "-weekly-monthly-daily+PRIORITY=\"B\"")
					("wc" "不重要且紧急的任务" tags-todo "+PRIORITY=\"C\"")
					("A" "安标签列出所有待办"
					 ((stuck "") ;; stuck用于找出没有标记下一步的条目，视为卡住，参考 https://orgmode.org/manual/Stuck-projects.html 
						(tags-todo "复习")
            (tags-todo "工作事项")
            (tags-todo "学习事项")
						(tags-todo "个人爱好事项")
            (tags-todo "每日必做")
            (tags-todo "每周必做")
            (tags-todo "leetcode")
            (tags-todo "code")
            (tags-todo "theory")
						(tags-todo "algorithm")
						(tags-todo "emacs")))
					("d" "每日仪表盘"
					 ;; 这里就是用了agenda
					 ((agenda "" ((org-agenda-span 1)))           ; 1. 显示今天的日程
            (tags-todo "+PRIORITY=\"A\""                ; 2. 显示所有优先级为 A 的任务
                       ((org-agenda-overriding-header "🔥 高优先级待办")))
            (tags-todo "项目管理"                        ; 3. 显示所有标记为 PROJECT 的任务
                       ((org-agenda-overriding-header "🚀 重点项目")))
            (todo "DOING"                             ; 4. 显示正在进行中的任务
									((org-agenda-overriding-header "🏗️ 推进中...")))))))

  (setq-default org-agenda-dir "~/workspace/projects/org/")
  (setq org-agenda-file-task (expand-file-name "task.org" org-agenda-dir))
  (setq org-agenda-file-note (expand-file-name "notes.org" org-agenda-dir))
  (setq org-agenda-file-play (expand-file-name "play.org" org-agenda-dir))
  (setq org-agenda-file-idea (expand-file-name "idea.org" org-agenda-dir))
  (setq org-agenda-file-learn (expand-file-name "learn.org" org-agenda-dir))
  (setq org-agenda-file-other (expand-file-name "other.org" org-agenda-dir))
  (setq org-agenda-file-leetcode (expand-file-name "leetcode.org" org-agenda-dir))
  (setq org-agenda-file-calendar (expand-file-name "calendar.org" org-agenda-dir))
  (setq org-agenda-file-finished (expand-file-name "finished.org" org-agenda-dir))
  (setq org-agenda-file-canceled (expand-file-name "canceled.org" org-agenda-dir))
  (setq org-agenda-file-review (expand-file-name "review.org" org-agenda-dir))
  (setq org-agenda-file-project (expand-file-name "project.org" org-agenda-dir))
  (setq org-refile-targets '((org-agenda-files :maxlevel . 1)))
  (setq org-capture-templates
				'(
					("w" "工作，高优先级" entry (file+headline org-agenda-file-task "工作事项")
					 "* TODO [#A] %? :工作事项: \n  %i\n"
					 :empty-lines 1)
					("p" "项目，中优先级" entry (file+headline org-agenda-file-project "项目管理")
					 "* TODO [#B] %? :项目: \n  %i\n"
					 :empty-lines 1)
					("l" "学习，中优先级" entry (file+headline org-agenda-file-learn "学习事项")
					 "* TODO [#B] %? :学习事项: \n  %i\n"
					 :empty-lines 1)
					("a" "算法攻略，中优先级" entry (file+headline org-agenda-file-leetcode "算法攻略")
					 "* TODO [#B] %? :算法突破: \n  %i\n"
					 :empty-lines 1)
					("e" "玩，低优先级" entry (file+headline org-agenda-file-play "个人爱好事项")
					 "* TODO [#E] %? :个人爱好事项: \n  %i\n"
					 :empty-lines 1)
					("o" "其他杂项，低优先级" entry (file+headline org-agenda-file-other "杂项")
					 "* TODO [#E] %? :杂项: \n  %i\n"
					 :empty-lines 1)
					("n" "笔记记录，无优先级" entry (file+headline org-agenda-file-note "快速笔记")
					 "* %? :快速笔记: \n  %i\n %U"
					 :empty-lines 1)
					("i" "点子速记，无优先级" entry (file+headline org-agenda-file-idea "闪现点子")
					 "* %? :闪现点子: \n  %i\n %U"
					 :empty-lines 1)
					("f" "已完成" entry (file+headline org-agenda-file-finished "已完成")
					 "* %? :已完成: \n  %i\n %U"
					 :empty-lines 1)
					("r" "待复习项目" entry (file+headline org-agenda-file-review "复习")
					 "* REVIEW [#B] %? :复习: \n  %i\n %U"
					 :empty-lines 1)
					)))

;;番茄钟工作法
(use-package org-pomodoro
  :config
  ;; 音效是否开启
  (setq org-pomodoro-start-sound-p t)
  (setq org-pomodoro-ticking-sound-p nil)
  (setq org-pomodoro-audio-player "/opt/homebrew/bin/mpv")
  ;; 番茄钟长
  (setq org-pomodoro-length 25)
  (setq org-pomodoro-short-break-length 5)
  (setq org-pomodoro-long-break-length 20)
  ;; 番茄钟音效
  (setq org-pomodoro-start-sound "/Users/pg/workspace/sound-effects/bell.wav")
  (setq org-pomodoro-finished-sound "/Users/pg/workspace/sound-effects/success.mp3")
  ;;(setq org-pomodoro-finished-sound "/Users/pg/workspace/sound-effects/success.mp3")
  (setq org-pomodoro-short-break-sound "/Users/pg/workspace/sound-effects/long-bell.mp3")
  (setq org-pomodoro-long-break-sound "/Users/pg/workspace/sound-effects/罗刹海市.wav")
  ;; 配置音量
  (setq org-pomodoro-start-sound-args "-volume 98")
  (setq org-pomodoro-finished-sound-args "-volume 98")
  (setq org-pomodoro-long-break-sound-args "-volume 98")
  (setq org-pomodoro-short-break-sound-args "-volume 98")
  (setq org-pomodoro-ticking-sound-args "-volume 98"))

;; 用于在org中使用checkbox
(use-package org-contrib
  :pin "nongnu"
  :ensure t
  :init
  :after org
  :config
  (require 'org-checklist)
  (add-to-list 'org-modules 'org-checklist)
  )


;; hugo是一个静态博客生成工具，采用markdown格式
;; ox-hugo用于将org导出为hugo所需的md，最终放到hugo博客目录中(org文件中定义了导出位置)
(use-package ox-hugo
  :ensure t
  :after ox)

;; 为org-capture增加一个自定义命令，用于写hugo博客
(with-eval-after-load 'org-capture
  (defun org-hugo-new-subtree-post-capture-template ()
    "Returns `org-capture' template string for new Hugo post.
See `org-capture-templates' for more information."
    (let* ((title (read-from-minibuffer "Post Title: ")) ;Prompt to enter the post title
           (fname (org-hugo-slug title)))
      (mapconcat #'identity
                 `(
                   ,(concat "* TODO " title)
                   ":PROPERTIES:"
                   ,(concat ":EXPORT_FILE_NAME: " fname)
									 ":SLUG: "
									 ,(concat ":RELEASE_DATE: " (format-time-string "%Y%m%d"))
                   ":END:"
                   "\n\n")          ;Place the cursor here finally
                 "\n")))

  (add-to-list 'org-capture-templates
               '("h"                ;`org-capture' binding + h
                 "Hugo post"
                 entry
                 ;; It is assumed that below file is present in `org-directory'
                 ;; and that it has a "Blog Ideas" heading. It can even be a
                 ;; symlink pointing to the actual location of all-posts.org!
                 (file+headline "/Users/pg/github/jsycdut.github.io/all-blogs.org" "发布于Github Pages上的静态博客")
                 (function org-hugo-new-subtree-post-capture-template))))

;; 启用 plantuml 语言支持
(org-babel-do-load-languages
 'org-babel-load-languages
 '((plantuml . t)))

;; 指定 plantuml jar 文件的具体路径
(setq org-plantuml-jar-path (expand-file-name "/Users/pg/plantuml/plantuml-1.2026.2.jar"))

(use-package org-download
	:ensure t
	:hook
	(dired-mode . org-download-enable))

(provide 'init-org)
