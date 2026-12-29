;;; yaml.el --- YAML 语言模式与 Eglot 配置 -*- lexical-binding: t; -*-

;;; Commentary:
;; YAML 语言的 major mode、扩展名关联、键名高亮修正与 Eglot 自动连接。
;; 由 init.el 中的 language/yaml 开关加载。

;;; Code:

(require 'yaml-mode)
(require 'eglot)

(add-to-list 'auto-mode-alist '("\\.ya?ml\\'" . yaml-mode))

;; Catppuccin 中 font-lock-variable-name-face 与正文同色，而 yaml-mode
;; 用它高亮 YAML 键，会让键名看起来没有高亮。这里只在该 buffer 内
;; 把 variable-name-face 重映射为 property-name-face（Catppuccin 中为蓝色）。
(defun language/yaml--visible-keys ()
  "让 yaml-mode 的键名颜色与正文区分开。"
  (face-remap-add-relative 'font-lock-variable-name-face
                           'font-lock-property-name-face))
(add-hook 'yaml-mode-hook #'language/yaml--visible-keys)

(defun language/yaml--maybe-eglot ()
  "找到 yaml-language-server 时自动启动 Eglot。"
  (when (executable-find "yaml-language-server")
    (eglot-ensure)))

(add-hook 'yaml-mode-hook #'language/yaml--maybe-eglot)
(add-hook 'yaml-ts-mode-hook #'language/yaml--maybe-eglot)

(provide 'language/yaml)
;;; yaml.el ends here
