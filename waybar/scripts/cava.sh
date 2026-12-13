#!/bin/bash

# если fifo умер — пересоздаём
[[ -p /tmp/cava.fifo ]] || mkfifo /tmp/cava.fifo

# запускаем cava если не запущена
pgrep -x cava >/dev/null || cava &

# читаем одну строку
read -r line < /tmp/cava.fifo

# превращаем цифры в бары
echo "$line" | sed \
  -e 's/0/▁/g' \
  -e 's/1/▂/g' \
  -e 's/2/▃/g' \
  -e 's/3/▄/g' \
  -e 's/4/▅/g' \
  -e 's/5/▆/g' \
  -e 's/6/▇/g' \
  -e 's/7/█/g'
