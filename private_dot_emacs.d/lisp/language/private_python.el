;;; python.el --- Python 语言与 Eglot 配置 -*- lexical-binding: t; -*-

;;; Commentary:
;; Python 使用内置 python-mode；找到语言服务器时自动启动 Eglot。
;; 由 init.el 中的 language/python 开关加载。

;;; Code:

(require 'eglot)

(defun language/python--maybe-eglot ()
  "找到可用的 Python 语言服务器时自动启动 Eglot。"
  (when (or (executable-find "pyright-langserver")
            (executable-find "basedpyright-langserver")
            (executable-find "pylsp"))
    (eglot-ensure)))

(add-hook 'python-mode-hook #'language/python--maybe-eglot)
(add-hook 'python-ts-mode-hook #'language/python--maybe-eglot)

(provide 'language/python)
;;; python.el ends here
