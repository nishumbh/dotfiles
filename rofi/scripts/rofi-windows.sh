#!/bin/bash
# Alt+Tab Window Switcher using rofi's built-in window mode
# Shows all windows across all workspaces with workspace + title
# Uses: rofi -show window
# Usage: rofi-windows.sh

case "$1" in
    list)
        i3-msg -t get_tree > /tmp/rofi-window-tree.json 2>/dev/null
        python3 - << 'PY'
import json
with open('/tmp/rofi-window-tree.json') as f:
    tree = json.load(f)
windows = []
def walk(node, ws):
    if node.get('type') == 'workspace':
        ws = node.get('name')
    if node.get('window'):
        wp = node.get('window_properties', {})
        windows.append({
            'workspace': str(ws),
            'title': str(wp.get('title') or 'Unknown'),
            'class': str(wp.get('class') or 'Unknown'),
        })
    for n in node.get('nodes', []) + node.get('floating_nodes', []):
        walk(n, ws)
walk(tree, None)
for w in sorted(windows, key=lambda x: (int(''.join(filter(str.isdigit, x['workspace'])) or 0), x['title'].lower())):
    print(f"{w['workspace']}\t{w['title']}\t{w['class']}")
PY
        exit 0
        ;;
esac

# Main: use rofi's built-in window mode (Alt+Tab behavior)
rofi -show window \
    -theme /home/nish/.config/rofi/config.rasi