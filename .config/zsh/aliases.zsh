# terminal
alias c='clear'
alias cat='bat' more='bat' less='bat'
alias ls='eza --icons=always'

alias ez='exec zsh'

# git
alias gpu='git push origin HEAD'
alias gp='git pull'
alias gs='git status'
alias gl='git log --pretty=format:"%C(yellow)%h %Cred%ad %Cblue%<(20,trunc)%aN %Creset%s %C(auto)%d" --date=format:"%Y-%m-%d %H:%M:%S" --decorate -n 15'
alias gf='git fetch'
alias gco='git checkout'
alias ga='git add . --all'
alias gb='git switch -'
alias gcm='git checkout main'
alias gm='git modify'
alias gma='git merge --abort'
alias grh='git reset --hard'
alias gu='git reset --soft HEAD~1'
alias gc='git commit'

# github
alias gho='gh browse'
alias ghp='gh pr create'
