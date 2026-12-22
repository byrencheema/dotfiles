# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# History and globbing (no_nomatch lets unmatched globs like --include=*.ts through)
HISTSIZE=100000
SAVEHIST=100000
setopt share_history hist_ignore_all_dups no_nomatch

# Aliases and shell functions
[[ ! -f ~/.aliases ]] || source ~/.aliases

# Completion
autoload -Uz compinit && compinit
zstyle ":completion:*" matcher-list "m:{a-zA-Z}={A-Za-z}" "r:|=*" "l:|=* r:|=*"
zstyle ":completion:*" completer _complete _approximate
zstyle ":completion:*:approximate:*" max-errors 1 numeric
zstyle ":completion:*" list-colors "di=34" "ln=36" "ex=32"
zstyle ":completion:*:descriptions" format "[%d]"

export FZF_DEFAULT_OPTS="--layout=reverse --info=hidden --no-separator --pointer='▌' --gutter=' ' --color=bg:-1,bg+:#363537,fg:#bab6c0,fg+:#f7f1ff,hl:#5ad4e6,hl+:#5ad4e6,prompt:#fce566,pointer:#fce566,header:#8b888f,border:#525053"

# Only for a person at a prompt. Claude and Codex load this file too and need plain cd, ls and tab.
if [[ -o zle && -z $CLAUDECODE ]]; then
  # Tab opens a searchable list, with a folder preview for cd
  source /opt/homebrew/share/fzf-tab/fzf-tab.zsh
  zstyle ":completion:*" menu no
  zstyle ":fzf-tab:*" use-fzf-default-opts yes
  zstyle ":fzf-tab:*" switch-group "<" ">"
  zstyle ":fzf-tab:complete:(cd|ls|eza|nvim|open):*" fzf-preview '[[ -d $realpath ]] && eza -1 --color=always --icons=always --group-directories-first $realpath || head -80 $realpath'

  # cd works as normal, and also jumps to any folder you have been in: cd head
  eval "$(zoxide init zsh --cmd cd)"

  # Up and down search history for what is already typed
  autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
  zle -N up-line-or-beginning-search
  zle -N down-line-or-beginning-search
  bindkey "^[[A" up-line-or-beginning-search "^[OA" up-line-or-beginning-search
  bindkey "^[[B" down-line-or-beginning-search "^[OB" down-line-or-beginning-search

  alias ls="eza --icons=auto --group-directories-first"
  alias l="eza -la --icons=auto --group-directories-first --git --no-user --time-style=relative"
  alias ll="eza -l --icons=auto --group-directories-first --git --no-user --time-style=relative"
  alias la="eza -a --icons=auto --group-directories-first"
  alias lt="eza --tree --level=2 --icons=auto --group-directories-first --git-ignore"
else
  zstyle ":completion:*" menu select
fi

# Plugin configurations
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# fzf - only load if installed
if command -v fzf >/dev/null 2>&1; then
  eval "$(fzf --zsh)"
fi

# Prompt - load near end
source ~/powerlevel10k/powerlevel10k.zsh-theme

# Syntax highlighting - must be loaded last
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Secrets and machine-local overrides - never committed
[[ ! -f ~/.zshrc.local ]] || source ~/.zshrc.local

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
