#!/bin/sh
# (Re)start the eww bar and desktop widgets; i3 runs this on start and restart.
# In super eco (see ~/.local/bin/super-eco) only the bar runs, from a slowed-down copy of the config.
EWW=$HOME/.local/bin/eww
CONF=$HOME/.config/eww
RUN=${XDG_RUNTIME_DIR:-/tmp}
ECO=$RUN/eww-eco
LOG=$RUN/eww-launch.log
exec 9>"$RUN/eww-launch.lock"
flock 9                                   # one launch at a time
$EWW kill >/dev/null 2>&1
[ -d "$ECO" ] && $EWW -c "$ECO" kill >/dev/null 2>&1
n=0                                       # a stuck daemon gets forced after 3 s
while pgrep -u "$(id -u)" -x eww >/dev/null; do
    n=$((n + 1)); [ $n -gt 15 ] && pkill -9 -u "$(id -u)" -x eww; sleep 0.2
done
pkill -u "$(id -u)" -f 'eww/widgetd$'      # old keep-below helper
pgrep -u "$(id -u)" -f "eww/notif-click$" >/dev/null || setsid -f "$HOME/.config/eww/notif-click" 9>&- >/dev/null 2>&1

if [ -e "$CONF/.eco" ]; then
    mkdir -p "$ECO" && cp "$CONF/eww.scss" "$ECO/"
    awk '/^\(defpoll/ && match($0, /:interval "[0-9]+s"/) {
             n = substr($0, RSTART + 11, RLENGTH - 13) * 4
             $0 = substr($0, 1, RSTART - 1) ":interval \"" n "s\"" substr($0, RSTART + RLENGTH) }
         { gsub(/:duration "200ms"/, ":duration \"0ms\"")
           gsub(/\/\.local\/bin\/eww update/, "/.local/bin/eww -c " d " update")
           sub(/^\(defvar eco_on false\)/, "(defvar eco_on true)"); print }' d="$ECO" "$CONF/eww.yuck" > "$ECO/eww.yuck"
    $EWW -c "$ECO" daemon >"$LOG" 2>&1 9>&-
    $EWW -c "$ECO" open bar >>"$LOG" 2>&1 9>&-
    exit
fi
$EWW daemon >"$LOG" 2>&1 9>&-             # the daemon must not keep the lock
$EWW open-many bar desk_clock desk_stats desk_calendar desk_music >>"$LOG" 2>&1 9>&-
setsid -f "$CONF/widgetd" >>"$LOG" 2>&1 9>&-
