#!/bin/zsh
export TERM=xterm-256color

NEWLINE=$'\n'

ZSH_THEME_GIT_PROMPT_ADDED="%{$fg[green]%} A"
ZSH_THEME_GIT_PROMPT_MODIFIED="%{$fg[yellow]%} M"
ZSH_THEME_GIT_PROMPT_DELETED="%{$fg[red]%} D"
ZSH_THEME_GIT_PROMPT_RENAMED="%{$fg[cyan]%} M"
ZSH_THEME_GIT_PROMPT_UNMERGED="%{$fg[magenta]%} U"
ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$fg[blue]%} ?"

return_status="%(?.✔.%{$fg[red]%}✘%f)"

RPROMPT='[%D{%L:%M:%S %p}]'

PS1='%F{166}%~ %F{106}$(git_current_branch)$(git_prompt_status) %{$reset_color%} ${NEWLINE}${return_status} '
