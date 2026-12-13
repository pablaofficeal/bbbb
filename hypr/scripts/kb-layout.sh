#!/bin/bash
# Скрипт для отображения текущей раскладки клавиатуры в Waybar

hyprctl devices -j | jq -r '.keyboards[] | select(.main == true) | .active_keymap' | head -n1 | cut -c1-2 | tr '[:lower:]' '[:upper:]' > /tmp/kb_layout
