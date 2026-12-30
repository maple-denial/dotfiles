;;; early-init.el --- 启动早期的平台环境准备 -*- lexical-binding: t; -*-
;;; Commentary:
;; 在 package 自动激活和 init.el 之前加载平台配置。
;; 目前只有 Windows 需要：像 emacs-k 这样自带工具链的构建，
;; 需要尽早把 Emacs 安装目录加入 exec-path/PATH，供 native-comp 调用编译器。
;;该版本emacs安装指令
; scoop bucket add kiennq-scoop https://github.com/kiennq/scoop-misc
; scoop install emacs-k
;;; Code:

(when (eq system-type 'windows-nt)
  (add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))
  (require 'platform/windows))

;;; early-init.el ends here
