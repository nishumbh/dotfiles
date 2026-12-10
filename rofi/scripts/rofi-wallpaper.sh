#!/bin/bash
# Rofi Wallpaper Selector for i3
# Lists images in Wallpapers dir, copies selection to wallpaper.png,
# sets it via feh, and reloads i3.

WALLDIR="/home/nish/Pictures/Wallpapers"
CURRENT="$WALLDIR/wallpaper.png"

# Find image files in wallpaper dir (exclude wallpaper.png itself from picker)
mapfile -t WALLPAPERS < <(
    find "$WALLDIR" -maxdepth 1 -type f \
        \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' -o -iname '*.bmp' \) \
        -printf '%f\n' | sort
)

if [ ${#WALLPAPERS[@]} -eq 0 ]; then
    rofi -e "No wallpapers found in $WALLDIR" -theme /home/nish/.config/rofi/config-wallpaper.rasi
    exit 1
fi

# Build display list with relative paths, mark current
display=""
for w in "${WALLPAPERS[@]}"; do
    if [ "$w" = "wallpaper.png" ]; then
        display+="✅ $w (current)\n"
    else
        display+="$w\n"
    fi
done

# Show rofi with image previews
selection=$(printf '%b' "$display" | rofi -dmenu -i -p "🖼️ Wallpaper" \
    -theme /home/nish/.config/rofi/config-wallpaper.rasi)

# Strip the emoji marker and (current) annotation to get the filename
filename=$(echo "$selection" | sed -E 's/^✅ //; s/ \(current\)$//')

if [ -z "$filename" ]; then
    exit 0
fi

# Resolve to full path
filepath="$WALLDIR/$filename"
if [ ! -f "$filepath" ]; then
    rofi -e "File not found: $filepath" -theme /home/nish/.config/rofi/config-wallpaper.rasi
    exit 1
fi

# Copy selected file to wallpaper.png
cp "$filepath" "$CURRENT"

# Set wallpaper with feh
feh --bg-fill "$CURRENT"

# Update .fehbg to match
echo "#!/bin/sh
feh --no-fehbg --bg-fill '$CURRENT' " > /home/nish/.fehbg
chmod +x /home/nish/.fehbg

# Reload i3 so exec_always picks up the new wallpaper
i3-msg reload >/dev/null 2>&1

notify-send -u normal "Wallpaper changed" "$filename" 2>/dev/null