;;; windows.el --- Windows 平台配置 -*- lexical-binding: t; -*-

;; 仅适用于自带工具链的 Windows 便携构建（如 emacs-k）
(add-to-list 'exec-path invocation-directory)
(setenv "PATH" (concat invocation-directory path-separator (getenv "PATH")))

;;; Commentary:
;; Windows 原生 Emacs 专用配置，由 init.el 按 system-type 加载。
;; 共享配置放在 init.el，WSL/Linux 专用配置放在 linux.el。

;;; Code:

;; Windows 上 Git 自带的 MSYS 版 gpg 不认 c:/... 路径，会报
;; keyblock resource ... No such file or directory；改用 Gpg4win 的原生 gpg。
;; 注意：epg-find-configuration 只认经 customize 设置的 epg-gpg-program，
;; 普通 setq 会被忽略，所以这里必须用 customize-set-variable。
(when (file-exists-p "F:/Scoop/apps/gpg4win/current/GnuPG/bin/gpg.exe")
  (customize-set-variable 'epg-gpg-program
                          "F:/Scoop/apps/gpg4win/current/GnuPG/bin/gpg.exe")
  (setq epg--configurations nil))

;; .bat/.cmd/.reg 使用 Windows 行尾编码
(add-to-list 'auto-coding-alist
             '("\\.\\(?:bat\\|cmd\\|reg\\)\\'" . utf-8-dos))

;; 语言服务器可执行文件搜索路径：
;; - Scoop 的 npm 全局 bin：npm install -g 安装的 pyright/yaml-language-server
;; - 标准 rustup 的 cargo bin：%USERPROFILE%\.cargo\bin
(dolist (dir (delete nil
                     (list "F:/Scoop/persist/nodejs/bin"
                           (let ((profile (getenv "USERPROFILE")))
                             (and profile
                                  (expand-file-name ".cargo/bin" profile))))))
  (when (file-directory-p dir)
    (add-to-list 'exec-path dir)
    (unless (member dir (split-string (or (getenv "PATH") "") path-separator))
      (setenv "PATH" (concat dir path-separator (getenv "PATH"))))))

(provide 'platform/windows)
;;; windows.el ends here
