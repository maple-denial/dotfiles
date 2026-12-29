;;; rust.el --- Rust 语言模式与 Eglot 配置 -*- lexical-binding: t; -*-

;;; Commentary:
;; Rust 语言的 major mode、扩展名关联与 Eglot 自动连接。
;; 由 init.el 中的 language/rust 开关加载。

;;; Code:

(require 'rust-mode)
(require 'eglot)

(add-to-list 'auto-mode-alist '("\\.rs\\'" . rust-mode))

(defun language/rust--maybe-eglot ()
  "找到 rust-analyzer 时自动启动 Eglot。"
  (when (executable-find "rust-analyzer")
    (eglot-ensure)))

(add-hook 'rust-mode-hook #'language/rust--maybe-eglot)
(add-hook 'rust-ts-mode-hook #'language/rust--maybe-eglot)

(provide 'language/rust)
;;; rust.el ends here
