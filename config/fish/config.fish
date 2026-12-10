# Disable greeting
set -g fish_greeting

# Editor
set -gx EDITOR vim
set -gx VISUAL vim

# Aliases
alias ll "ls -lah"
alias gs "git status"
alias gp "git pull"
alias v "vim"
alias c "clear"

# Start fastfetch for interactive sessions
if status is-interactive
    fastfetch
end
