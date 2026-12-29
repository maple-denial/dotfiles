;;; package-init.el --- ELPA 软件源 -*- lexical-binding: t; -*-
;;; Commentary:
;; 官方 ELPA 源配置，独立于 init.el；
;; 由 init.el 在把 lisp/ 加入 load-path 之后加载。
;; Emacs 27+ 启动时会自动激活已安装的包，所以这里不调用 package-initialize
;; （在 init 文件中显式调用会产生 "Unnecessary call" 警告）。
;;; Code:

;; egfx-browser 安装说明（只需执行一次）：
;; M-x package-refresh-contents RET
;; M-x package-install RET egfx-browser RET
;; M-x egfx-install-all-native RET ;; 或安装包运行 M-x egfx-install-native


(require 'package)
(add-to-list 'package-archives
             '("egfx" . "https://emacs-gfx.github.io/packages/") t)
(add-to-list 'package-archives '("etaf" . "https://etaf.top/packages/"))

(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)


;;(unless package-archive-contents  (package-refresh-contents))

(require 'use-package)
(provide 'package-init)
;;; package-init.el ends here

