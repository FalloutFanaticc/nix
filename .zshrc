# =================================
# Developer Power User Configuration
# =================================

# Zoxide - smart directory navigation
eval "$(zoxide init zsh)"

# Eza - modern ls
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first'
alias la='eza -a --icons --group-directories-first'
alias lt='eza --tree --icons'
alias tree2='eza --tree --level=2 --icons'
alias tree3='eza --tree --level=3 --icons'

# Navigation
alias c='z'
alias zi='zi'

# NixOS
alias nixrebuild='sudo nixos-rebuild switch'
alias nixupgrade='sudo nixos-rebuild switch --upgrade'
alias nixclean='sudo nix-collect-garbage -d'
alias nixbuild='sudo nixos-rebuild build'
alias nixcheck='sudo nixos-rebuild dry-build'
alias nixconfig='sudo nvim /etc/nixos/configuration.nix'

# =================================
# Git Power User Aliases
# =================================
alias gs="git status"
alias ga="git add"
alias gaa="git add --all"
alias gc="git commit"
alias gcm="git commit -m"
alias gp="git push"
alias gl="git pull"
alias gd="git diff"
alias gco="git checkout"
alias gb="git branch"
alias glog="git log --oneline --graph --decorate -20"

# =================================
# Directory Navigation
# =================================
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias home="cd ~"
alias projects="cd ~/Projects"
function croot() {
  local root=$(git rev-parse --show-toplevel 2>/dev/null)
  if [[ -n "$root" ]]; then
    cd "$root"
  else
    echo "Not inside a Git repository"
    return 1
  fi
}


# Starship prompt
eval "$(starship init zsh)"

# Dynamic terminal title
function set_terminal_title() {
  print -Pn "]0;%n@%m: %~"
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd set_terminal_title

