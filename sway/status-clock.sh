#!/bin/sh

while true; do
    input_method=$(fcitx5-remote --check -n 2>/dev/null)
    case "$input_method" in
        pinyin) language=cn ;;
        mozc) language=jp ;;
        keyboard-*|'') language=en ;;
        *) language=$input_method ;;
    esac
    printf '%s  %s\n' "$language" "$(date '+%Y-%m-%d %H:%M')"
    sleep 1
done
