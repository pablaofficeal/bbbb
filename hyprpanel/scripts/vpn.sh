#!/bin/bash
# VPN (WireGuard через NetworkManager) для HyprPanel.
#   vpn.sh        — JSON для модуля: {"alt":"on|off","text":"..."}
#   vpn.sh toggle — поднять/опустить туннель
# Если WireGuard-подключений в NM нет — пустой вывод (модуль скрывается).

conn=$(nmcli -t -f NAME,TYPE connection show | awk -F: '$2=="wireguard"{print $1; exit}')
[ -z "$conn" ] && exit 0

active=$(nmcli -t -f NAME connection show --active | grep -Fx "$conn")

if [ "$1" = "toggle" ]; then
    if [ -n "$active" ]; then
        nmcli connection down "$conn" >/dev/null 2>&1
    else
        nmcli connection up "$conn" >/dev/null 2>&1 \
            || notify-send -a VPN "VPN" "Не удалось подключить $conn"
    fi
    exit 0
fi

if [ -n "$active" ]; then
    printf '{"alt":"on","text":"VPN","tooltip":"%s: подключён · клик — отключить"}\n' "$conn"
else
    printf '{"alt":"off","text":"","tooltip":"%s: выключен · клик — подключить"}\n' "$conn"
fi
