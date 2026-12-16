# config.nu
#
# Installed by:
# version = "0.116.1"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings,
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
$env.config.show_banner = false
source $"($nu.cache-dir)/carapace.nu"
source /home/maple/.config/nushell/bluefin-cli.nu # bluefin-cli shell-config

# go install 安装的二进制目录（GOBIN 默认 $HOME/go/bin）
$env.PATH = ($env.PATH | prepend ($env.HOME | path join "go" "bin"))
$env.PATH = ($env.PATH | prepend ($env.HOME | path join ".dx" "bin"))

# ls 默认使用 eza 的长格式 + 图标（nushell 内建 ls 不支持 --icons）
alias ls = ^eza -l --icons=always
