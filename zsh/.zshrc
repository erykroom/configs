# ── Oh-My-Zsh ───────────────────────────────────────────────
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="tjkirch"

# Plugins
plugins=(
  zsh-autosuggestions
  colored-man-pages
  zsh-syntax-highlighting   # must stay last
)

source $ZSH/oh-my-zsh.sh

# ── Editor ──────────────────────────────────────────────────
export EDITOR=nvim
export VISUAL=nvim

# ── History ─────────────────────────────────────────────────
HISTSIZE=100000
SAVEHIST=100000

setopt HIST_IGNORE_DUPS     # skip exact duplicate commands
setopt HIST_IGNORE_SPACE    # skip commands prefixed with a space
setopt SHARE_HISTORY        # share history across all sessions
setopt HIST_VERIFY          # show expanded history command before running it
setopt HIST_REDUCE_BLANKS   # strip superfluous blanks
setopt EXTENDED_HISTORY     # save timestamp + duration per entry

# ── Local, private settings ──────────────────────────────────
[ -f ~/.zshrc.local ] && source ~/.zshrc.local   # private, not in the repo

# ── Aliases ─────────────────────────────────────────────────
alias cat='bat'

# eza — core
alias ls='eza --icons=auto'
alias ll='eza -lah --icons=auto --git'
alias lt='eza --tree --level=2 --icons=auto'
alias la='eza -A --icons=auto'
alias l='eza -F --icons=auto'
alias llt='eza -lah --icons=auto --git --tree --level=2'
alias lr='eza -lah --icons=auto --git --sort=modified'

compdef eza=ls

alias grep='grep --color=auto'
alias c='clear'
alias ..='cd ..'
alias ...='cd ../..'
alias zshrc='$EDITOR ~/.zshrc'
alias szsh='source ~/.zshrc'

# Navigation
alias downloads='cd ~/Downloads'

alias dq="duckdb -c \"SELECT * FROM read_parquet('/dev/stdin') LIMIT 20;\""

# cd to last ranger directory on exit
ranger-cd() {
    local tempfile="$(mktemp)"
    ranger --choosedir="$tempfile" "${@:-$(pwd)}"
    if [ -f "$tempfile" ] && [ "$(cat "$tempfile")" != "$(pwd)" ]; then
        cd "$(cat "$tempfile")"
    fi
    rm -f "$tempfile"
}
alias ranger='ranger-cd'

# yazi: cd to its last directory on quit (q); Q quits without cd
y() {
    local tmp cwd; tmp="$(mktemp -t yazi-cwd.XXXXXX)"
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
    command rm -f -- "$tmp"
}

# ── bat ─────────────────────────────────────────────────────
export BAT_THEME="OneHalfDark"

# ── fzf ─────────────────────────────────────────────────────
[ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
[ -f /usr/share/fzf/completion.zsh ]   && source /usr/share/fzf/completion.zsh

export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'

if command -v fd &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git --exclude node_modules'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi

# ── Functions ────────────────────────────────────────────────

prevent_sleep() {
    echo "Preventing sleep... press Ctrl+C to stop"
    systemd-inhibit --what=sleep:idle --who="$USER" --why="Manual override" sleep infinity
}

# ── Misc exports ─────────────────────────────────────────────
export CRYPTOGRAPHY_OPENSSL_NO_LEGACY=1

[[ ":$PATH:" != *":$HOME/.local/bin:"* ]] && export PATH="$HOME/.local/bin:$PATH"

