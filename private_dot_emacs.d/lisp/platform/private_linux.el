;;; linux.el --- WSL/Linux 平台配置 -*- lexical-binding: t; -*-

;;; Commentary:
;; WSL/Linux 专用配置，由 init.el 按 system-type 加载。
;; 共享配置放在 init.el，Windows 专用配置放在 windows.el。

;;; Code:

;; 语言服务器及相关工具所在目录：
;; - ~/.local/bin：npm 用户级安装的 pyright-langserver、yaml-language-server
;; - ~/.cargo/bin：rustup/cargo 安装的工具
;; - Homebrew bin：Node，npm 全局命令依赖它
;; exec-path 供 Emacs 查找语言服务器；PATH 供语言服务器子进程查找工具。
(dolist (dir (list (expand-file-name "~/.local/bin")
                   (expand-file-name "~/.cargo/bin")
                   "/home/linuxbrew/.linuxbrew/bin"))
  (when (file-directory-p dir)
    (add-to-list 'exec-path dir)
    (unless (member dir (split-string (or (getenv "PATH") "") path-separator))
      (setenv "PATH" (concat dir path-separator (getenv "PATH"))))))

;; dsh-emacs 插件位于本机 WSL 的 ~/dsh-emacs；目录不存在时跳过，避免拖垮启动。
(let ((dsh-dir (expand-file-name "~/dsh-emacs")))
  (when (file-directory-p dsh-dir)
    (add-to-list 'load-path dsh-dir)
    (require 'dsh-emacs)))

(provide 'platform/linux)
;;; linux.el ends here
