#!/bin/bash
# Индикатор/переключатель WireGuard через NetworkManager.
# Без аргументов — JSON для waybar; "toggle" — поднять/опустить туннель.
# Если WireGuard-подключений в NM нет — пустой вывод, модуль скрыт.

conn=$(nmcli -t -f NAME,TYPE connection show | awk -F: '$2=="wireguard"{print $1; exit}')
[ -z "$conn" ] && exit 0

active=$(nmcli -t -f NAME connection show --active | grep -Fx "$conn")

if [ "$1" = "toggle" ]; then
    if [ -n "$active" ]; then
        nmcli connection down "$conn" >/dev/null
    else
        nmcli connection up "$conn" >/dev/null
    fi
    pkill -RTMIN+8 waybar
    exit 0
fi

if [ -n "$active" ]; then
    printf '{"text":"󰦝","class":"on","tooltip":"VPN %s: подключён\\nклик — отключить"}\n' "$conn"
else
    printf '{"text":"󰦞","class":"off","tooltip":"VPN %s: выключен\\nклик — подключить"}\n' "$conn"
fi
