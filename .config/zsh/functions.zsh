# goat: https://github.com/liubenjamin/dots/blob/master/.config/zsh/functions.zsh#L120C1-L128C2
# search w/ ripgrep + fzf
frog() {
    rg --ignore-case --color=always --line-number --no-heading \
       --glob '!.git/*' --glob '!node_modules/*' --glob '!vendor/*' --glob '!static-apps/*' --glob '!.yarn/*' \
       --max-filesize 1M "${@:-.}" |
    fzf --ansi \
        --color 'hl:-1:underline,hl+:-1:underline:reverse' \
        --delimiter ':' \
        --bind "enter:execute(cursor -g {1}:{2})"
}

# kill process with fzf
kil() {
    local selection=$(ps -e -o pid,comm | fzf)
    local pid=$(echo "$selection" | awk '{print $1}')
    local pname=$(echo "$selection" | awk '{print $2}')
    if [[ -n "$pid" ]]; then
        kill -9 "$pid" > /dev/null 2>&1 && echo "Process $pname (PID $pid) killed."
    fi
}

# attach to or create tmux instance with fzf
tat() {
  local new="✚ New session..."
  local choice=$({ echo "$new"; tmux list-sessions -F "#{session_name}  [#{session_windows} win]#{?session_attached, (attached),}" 2>/dev/null; } | fzf --query="${1:-}")

  [[ -z "$choice" ]] && return

  if [[ "$choice" == "$new" ]]; then
    echo -n "Session name: "
    read name
    tmux new-session ${TMUX:+-d} -s "$name" ${TMUX:+&& tmux switch-client -t "$name"}
  else
    local session="${choice%%  *}"
    [[ -n "$TMUX" ]] && tmux switch-client -t "$session" || tmux attach-session -t "$session"
  fi
}

# delete tmux instance(s) with fzf
tdt() {
  tmux list-sessions -F "#{session_name}  [#{session_windows} win]#{?session_attached, (attached),}" 2>/dev/null \
    | fzf --multi \
    | while read -r line; do
        tmux kill-session -t "${line%%  *}"
      done
}

gnb() {
  git checkout -b "$USER-$(date +%Y%m%d-%H%M%S)${1:+-$1}"
}