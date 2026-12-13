#!/bin/bash
# «Бегущий машинный код» для hyprlock.
#   lock-rain.sh <id> <строк> <ширина>
# Каждый вызов добавляет одну строку снизу и отдаёт последние N —
# hyprlock дёргает скрипт по таймеру, текст «ползёт» вверх.
# Состояние — в $XDG_RUNTIME_DIR (tmpfs), никакого мусора на диске.

id=${1:-a}; n=${2:-40}; width=${3:-64}
state="${XDG_RUNTIME_DIR:-/tmp}/lock-rain-$id"

hex()  { printf '%02x' $((RANDOM % 256)); }
addr() { printf '0x7ff%04x%05x' $((RANDOM % 65536)) $((RANDOM * 31 % 1048576)); }
ip()   { printf '%d.%d.%d.%d' $((RANDOM%223+1)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%254+1)); }

line() {
    case $((RANDOM % 12)) in
        0|1|2) l="$(addr)  "; for _ in {1..12}; do l+="$(hex) "; done ;;
        3)  printf -v l '[%5d.%06d] kernel: auth: probe sector 0x%04x ... ok' $((RANDOM%9999)) $((RANDOM*30)) $RANDOM ;;
        4)  l="sshd[$((RANDOM%9000+1000))]: Failed password for root from $(ip) port $((RANDOM%60000+1024))" ;;
        5)  regs=(rax rbx rcx rdx rsi rdi r8 r9 r12 r15)
            ops=(mov xor lea cmp test sub add)
            l="${ops[RANDOM%7]}  ${regs[RANDOM%10]}, qword ptr [rbp-0x$(hex)]" ;;
        6)  l="SHA256  "; for _ in {1..4}; do l+="$(hex)$(hex)$(hex)$(hex) "; done ;;
        7)  l="pam_unix(hyprlock:auth): authentication failure; uid=0 euid=0" ;;
        8)  printf -v l 'decrypt block %04d/%04d  key=0x%s%s%s%s  [%s]' $((RANDOM%4096)) 4096 $(hex) $(hex) $(hex) $(hex) \
               "$( (( RANDOM % 5 )) && echo OK || echo FAIL )" ;;
        9)  l="tcp  $(ip):$((RANDOM%60000+1024)) -> $(ip):443  ESTABLISHED" ;;
        10) l="syscall  execve(\"/bin/sh\", [\"sh\", \"-c\"], 0x$(hex)$(hex)$(hex)) = -13 EACCES" ;;
        *)  l=""; for _ in {1..6}; do l+="$(hex)$(hex)$(hex)$(hex) "; done ;;
    esac
    printf '%s\n' "${l:0:$width}"
}

{ tail -n $((n - 1)) "$state" 2>/dev/null; line; } > "$state.tmp" && mv "$state.tmp" "$state"

# hyprlock понимает pango-разметку: экранируем < > &
sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' "$state"
