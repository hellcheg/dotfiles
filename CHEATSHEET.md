# Фишки и автоматизации

## 🎬 Видео и медиа

* **Автозапуск потоков `.m3u8` в mpv:** при копировании ссылки (Ctrl+C / ПКМ) плеер открывается сам.
  * *Где лежит:* `dotfiles/scripts/mpv-watch.sh` → `~/.config/scripts/mpv-watch.sh`
  * *Как запускается:* через `wl-paste --watch` в `spawn-at-startup` (`niri/config.kdl`)

## ⌨️ Хоткеи Niri

* `Mod + Shift + /` (`Mod+?`) — встроенная шпаргалка по всем биндам Niri
* `Mod + P` - Запуск Keepass
* `Mod + Shift + V` - поиск всех видео в Videos и Downloads и отображение через fuzzel с последующим запуском

## 🐚 Терминал (Fish)

## 🛠️ Развёртывание на чистой системе

* Конфиги раскидываются через GNU Stow (`stow <папка>` из `~/dotfiles`)
* Не забыть `chmod +x` для скриптов в `scripts/`
