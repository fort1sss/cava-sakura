#!/bin/bash
# Встановлює sakura для поточного користувача:  ./install.sh
#   - скрипт -> ~/.local/bin/sakura
#   - перевіряє залежності (python, numpy, parec або pw-record)
#   - у kitty вмикає керування через сокет, щоб sakura могла зменшувати шрифт на час роботи
set -e
cd "$(dirname "$(readlink -f "$0")")"
BIN="${BIN:-$HOME/.local/bin}"
install -Dm755 sakura "$BIN/sakura"
echo "sakura -> $BIN/sakura"

missing=()
command -v python3 >/dev/null || missing+=(python)
python3 -c 'import numpy' 2>/dev/null || missing+=(python-numpy)
command -v parec >/dev/null || command -v pw-record >/dev/null || missing+=(pipewire-pulse)
[ ${#missing[@]} -eq 0 ] || echo "!! не вистачає пакетів: ${missing[*]}   (Arch: sudo pacman -S ${missing[*]})"

KCONF="${XDG_CONFIG_HOME:-$HOME/.config}/kitty/kitty.conf"
if command -v kitty >/dev/null; then
    if [ -f "$KCONF" ] && grep -qE '^\s*allow_remote_control\s+(yes|socket-only|socket)' "$KCONF" \
       && grep -qE '^\s*listen_on\s' "$KCONF"; then
        echo "kitty: керування через сокет уже ввімкнене"
    else
        mkdir -p "$(dirname "$KCONF")"
        printf '\n# sakura: програми в kitty можуть керувати ним лише через сокет (зменшує шрифт на час роботи)\nallow_remote_control socket-only\nlisten_on unix:@kitty-{kitty_pid}\n' >> "$KCONF"
        echo "kitty: додав allow_remote_control socket-only + listen_on у $KCONF (діє в нових вікнах kitty)"
    fi
fi
case ":$PATH:" in *":$BIN:"*) ;; *) echo "!! додай $BIN у PATH" ;; esac
echo "Готово. Запуск: sakura   (без музики — ясно; увімкни музику — прийде гроза; демо: sakura --demo)"
