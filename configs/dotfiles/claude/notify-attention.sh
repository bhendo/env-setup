#!/bin/bash
# Toggle tmux window flags that signal Claude Code state.
#   @waiting → 🔔  needs attention now
#   @cold    → ❄️  prompt cache has gone cold (~5min idle)

[ -z "$TMUX_PANE" ] && exit 0

set_flag()   { tmux set-window-option -t "$TMUX_PANE" "@$1" 1; }
clear_flag() { tmux set-window-option -t "$TMUX_PANE" -u "@$1"; }

# Ring only when the window isn't on screen. The current tab hides the bell, so
# setting it there would make it appear after you leave a window you already saw.
ring() {
  local on_screen
  on_screen=$(tmux display-message -p -t "$TMUX_PANE" '#{&&:#{window_active},#{session_attached}}')
  [ "$on_screen" = 1 ] || set_flag waiting
}

case "$1" in
  attention)        ring ;;
  fresh)            ring; clear_flag cold ;;
  notify)
    # Notification hook: idle_prompt → ❄️, anything else (permission_prompt …) → 🔔
    type=$(jq -r '.notification_type // empty' 2>/dev/null)
    if [ "$type" = "idle_prompt" ]; then set_flag cold; else ring; fi
    ;;
  seen)             clear_flag waiting ;;
  reset)            clear_flag waiting; clear_flag cold ;;
  *) exit 2 ;;
esac
