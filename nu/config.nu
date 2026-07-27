# Nushell Config File — https://www.nushell.sh/book/configuration.html
# Nushell defaults: `config nu --default` and # `config nu --doc`

# --- Overrides ---
$env.config.show_banner = false
$env.config.cursor_shape = {
    emacs: line          # line | block | underscore | blink_line | blink_block | blink_underscore | inherit
    vi_insert: block
    vi_normal: underscore
}

# --- Aliases ---
alias lg = lazygit
alias vim = nvim
alias vi = nvim
alias l = lsd
alias ll = lsd -al
alias tree = lsd --tree

# --- Theme ---
source ~/.config/nushell/theme.nu
# @see: ~/.config/nushell/autoload/,
