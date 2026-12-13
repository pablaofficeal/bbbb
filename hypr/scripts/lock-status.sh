#!/bin/bash
# Нижняя строка hyprlock: ядро и аптайм
echo "kernel $(uname -r)  ·  uptime $(uptime -p | sed 's/^up //')"
