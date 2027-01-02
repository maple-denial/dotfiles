;;; init.el --- 个人 Emacs 配置 -*- lexical-binding: t; -*-
;;
;; 配置结构：
;; - init.el：WSL 与 Windows 共享的默认配置；
;; - lisp/platform/：平台相关配置（linux.el、windows.el）；
;; - lisp/language/：各语言模式与 Eglot 配置（rust.el、yaml.el、python.el）；
;; - lisp/package-init.el：ELPA 软件源。

;; Emacs 31 会对缺少 lexical-binding cookie 的 elisp 文件发出警告；
;; Fedora 的 mozc 包中 site-start.d/mozc-init.el 尚未修复，这里精确抑制该启动警告。
(add-to-list 'warning-suppress-log-types
             '(files missing-lexbind-cookie "/usr/share/emacs/site-lisp/site-start.d/mozc-init.el"))

;; 统一编码偏好：优先 UTF-8，默认使用 Unix 行尾。
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8-unix)

;; 允许在活动 minibuffer 中再次调用 minibuffer（如 EGAF / egfx-browser
;; 的输入提示内执行 M-x），避免 “minibuffer 不能在 minibuffer 中使用”。
;;(setq enable-recursive-minibuffers t)

;; 关闭提示音
(setq ring-bell-function #'ignore)

;; 先把 lisp/ 加入 load-path，才能加载其中的配置模块
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

;; ELPA 软件源配置（见 lisp/package-init.el）；已安装的包由 Emacs 启动时自动激活
(require 'package-init)

;; 平台相关配置：WSL/Linux 用 linux.el，Windows 用 windows.el
(cond
 ((eq system-type 'windows-nt) (require 'platform/windows))
 ((eq system-type 'gnu/linux) (require 'platform/linux)))

;; ===== 语言配置开关 =====
;; 语言模式与语言服务器配置位于 lisp/language/，每个语言一个文件。
;; 启用时保留对应的 (require ...) 行；关闭时在行首加一个分号。
;; 默认关闭的写法示例（取消行首分号即可启用）：
;; (require 'language/rust)
(require 'language/yaml)
;; (require 'language/python)


(global-set-key (kbd "C-@") 'set-mark-command)
;; 比默认 C-x C-b（buffer-menu）更强的内置 buffer 选择器
(global-set-key (kbd "C-x C-b") 'ibuffer)
;; which-key：按下前缀键（如 C-x）后停留片刻，自动弹出后续可用按键及对应命令
;; （Emacs 31 内置，无需额外安装）
(which-key-mode 1)
;; 按下前缀键后等待多久（秒）才弹出提示，默认 1 秒；调短一些响应更快
(setq which-key-idle-delay 0.3)

;; package.el 记录用户显式安装的包（依赖 egfx、egaf 由包元数据自动管理）
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("c4df9006b9eb32599d758800a32f3487c2cdf13826084511783b47d419024af2"
     default))
 '(package-selected-packages
   '(catppuccin-theme consult corfu egaf-mesh egaf-monitor egaf-ncm
		      egfx-browser egfx-mesh magit marginalia
		      orderless org rainbow-delimiters rust-mode
		      vertico vertico-posframe yaml-mode)))

;; 输入时在 buffer 里显示补全预览
(add-hook 'emacs-lisp-mode-hook #'completion-preview-mode)
(add-hook 'lisp-interaction-mode-hook #'completion-preview-mode)

;; 用 Emacs 自己的字节编译器/checkdoc 做实时检查
(add-hook 'emacs-lisp-mode-hook #'flymake-mode)
(add-hook 'lisp-interaction-mode-hook #'flymake-mode)

;; 关闭顶部菜单栏
(menu-bar-mode -1)

;; 关闭工具栏图标
(tool-bar-mode -1)
;; Maple Mono NF CN 等宽字体
(set-face-attribute 'default nil
                    :family "Maple Mono NF CN"
                    :height 140)

;; 代码块等使用 fixed-pitch face 的地方
(set-face-attribute 'fixed-pitch nil
                    :family "Maple Mono NF CN")

;; 中文也使用这个字体，避免回退到其他字体
(set-fontset-font t 'han "Maple Mono NF CN")
(set-fontset-font t 'cjk-misc "Maple Mono NF CN")

;;彩色括号
(use-package rainbow-delimiters
  :ensure t
  :hook (prog-mode . rainbow-delimiters-mode))

;; 加载 Catppuccin 主题
(use-package catppuccin-theme
  :ensure t
  :config
  ;(setq catppuccin-flavor 'mocha)
  (setq catppuccin-flavor 'latte)
  (load-theme 'catppuccin t))

;; 配置补全增强相关
(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 2)
  :init
  (global-corfu-mode 1)
  :config
  (require 'corfu-popupinfo)
  (corfu-popupinfo-mode 1))

;;显示行号
(global-display-line-numbers-mode 1)

;;高亮当前行
(global-hl-line-mode 1)

;; 1. Vertico：垂直补全界面
(use-package vertico
  :ensure t
  :init
  (vertico-mode 1)
  :config
  (setq vertico-cycle t))
(use-package vertico-posframe
  :ensure t
  :after vertico
  :config
  (vertico-posframe-mode  -1))
;; 2. Orderless：按空格拆词、无视顺序的模糊匹配
(use-package orderless
  :ensure t
  :init
  (setq completion-styles '(orderless basic)
        ;; 默认只有字面/正则匹配；加入 flex 后，egb 可以匹配 egfx-browser
        orderless-matching-styles '(orderless-flex orderless-literal orderless-regexp)
        ;; 文件补全也启用 Orderless；先模糊匹配，再回退到部分补全和基础匹配
        completion-category-overrides
        '((file (styles . (orderless partial-completion basic))))))

;; 3. Marginalia：给候选加说明，比如命令快捷键、文件信息等
(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1))

;; 4. Consult：带预览的搜索、buffer 切换等命令
;; C-s 精确搜索：仅在本次搜索期间把 completion-styles 临时设为 substring。
;; 注意不能只用 completion-category-overrides：类别样式会前置，仍会回退到全局
;; orderless，从而继续模糊匹配。
(defun my-consult-line-exact ()
  "用 consult-line 做精确搜索（连续字面匹配，不使用 orderless 模糊匹配）。"
  (interactive)
  (let ((old (default-value 'completion-styles)))
    (setq-default completion-styles '(substring))
    (unwind-protect
        (call-interactively #'consult-line)
      (setq-default completion-styles old))))

(use-package consult
  :ensure t
  :bind (("C-x b"   . consult-buffer)
         ("C-s"     . my-consult-line-exact)
         ("M-g g"   . consult-goto-line)
         ("M-y"     . consult-yank-pop)))

(use-package magit
  :ensure t
  :defer t)

;;(use-package egfx-browser  :ensure t  :defer t)

;;(use-package egaf-monitor :ensure t :defer t)

;; 最近文件：记录最近打开的文件，最多保留 100 项
(recentf-mode 1)
(setq recentf-max-saved-items 100)

;; 启用 Emacs server，让 emacsclient 可以复用当前实例
(unless noninteractive
  (require 'server)
  (unless (server-running-p)
    (server-start)))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
