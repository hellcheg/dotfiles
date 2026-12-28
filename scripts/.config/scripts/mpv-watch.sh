#!/usr/bin/env bash

content=$(wl-paste -n 2>/dev/null)
last_file="${XDG_RUNTIME_DIR:-/tmp}/mpv_last_watched_url"

if [[ -f "$last_file" && "$(cat "$last_file")" == "$content" ]]; then
  exit 0
fi

# Вариант 1: скопирована готовая команда из The Stream Detector (начинается с "mpv ")
if [[ "$content" =~ ^mpv[[:space:]].*\.m3u8 ]]; then
  echo "$content" >"$last_file"
  notify-send "MPV Auto-play" "Команда из Stream Detector, запускаю..."
  # Запускаем готовую команду со всеми флагами (--referrer, --user-agent и т.д.)
  bash -c "$content" &

  (
    sleep 30
    [[ -f "$last_file" && "$(cat "$last_file")" == "$content" ]] && rm -f "$last_file"
  ) &

# Вариант 2: скопирована обычная прямая ссылка .m3u8
elif [[ "$content" =~ ^https?://.*\.m3u8([?#].*)?$ ]]; then
  echo "$content" >"$last_file"
  notify-send "MPV Auto-play" "Найден поток m3u8, запускаю..."
  mpv "$content" &

  (
    sleep 30
    [[ -f "$last_file" && "$(cat "$last_file")" == "$content" ]] && rm -f "$last_file"
  ) &
fi
