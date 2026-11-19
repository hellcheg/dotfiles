#!/usr/bin/bash

SEARCH_DIRS=("$HOME/Videos" "$HOME/Downloads/")

MAX_LEN=25

selected=$(fd -t f --max-depth 2 -e mp4 -e mkv -e avi -e webm -e mov . "${SEARCH_DIRS[@]}" -0 |
  xargs -0 -P 8 -I {} bash -c '
    file="$1"
    max_len="$2"
    
    title=$(ffprobe -v error -show_entries format_tags=title -of default=noprint_wrappers=1:nokey=1 "$file" 2>/dev/null | head -n 1)
    
    if [[ -z "$title" ]]; then
      filename=$(basename "$file")
      title="${filename%.*}"
    fi

    title=$(echo "$title" | tr -d "\r\n")

    if (( ${#title} > max_len )); then
      display="${title:0:$((max_len - 1))}..."
    else
      display="$title"
    fi 

    printf "%s\t%s\n" "$display" "$file"
  ' _ {} "$MAX_LEN" |
  sort -f |
  fuzzel --dmenu --with-nth=1 --accept-nth=2 --prompt="Videos: " --width=40)

if [[ -n "$selected" ]]; then
  setsid -f mpv "$selected" >/dev/null 2>&1
fi
