#!/bin/bash
# Rofi Search with History
# Saves search queries to /tmp/rofi-search-history
# Usage:
#   rofi-search.sh          → interactive search prompt with history
#   rofi-search.sh save "q" → save query to history
#   rofi-search.sh dump     → print history

HISTFILE="/tmp/rofi-search-history"
MAX_ENTRIES=100
mkdir -p /tmp

case "$1" in
save)
  query="$2"
  [ -z "$query" ] && exit 0
  if [ -f "$HISTFILE" ]; then
    grep -v -F -x -- "$query" "$HISTFILE" >"${HISTFILE}.tmp" 2>/dev/null
    mv "${HISTFILE}.tmp" "$HISTFILE"
  fi
  printf '%s\n' "$query" >>"$HISTFILE"
  tail -n "$MAX_ENTRIES" "$HISTFILE" >"${HISTFILE}.tmp" && mv "${HISTFILE}.tmp" "$HISTFILE"
  exit 0
  ;;
dump)
  cat "$HISTFILE" 2>/dev/null
  exit 0
  ;;
esac

# Interactive: show history + allow typing a new search
selection=$({ [ -f "$HISTFILE" ] && tac "$HISTFILE"; } | rofi -dmenu -i -p "🔎 Search" -theme /home/nish/.config/rofi/config-search.rasi -filter "")
[ -z "$selection" ] && exit 0

# Save selection to history
"$0" save "$selection"

# Open in browser (Google)
firefox "https://www.google.com/search?q=$(python3 -c "import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))" "$selection")" &
