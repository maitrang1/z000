#!/bin/sh
dire=$(cd "$(dirname "$0")" && pwd -P); exez="$dire/zig-out/bin/as-sche"; lock="$HOME/.z000-data/x000/c000/v000/n000/as-sche/lf-lock-file.pid"; kill=0
for proc in /proc/[0-9]*; do case "$(readlink "$proc/exe" 2>/dev/null)" in "$exez"|"$exez (deleted)") kill "${proc#/proc/}"; kill=1;; esac; done
[ "$kill" = 1 ] && [ -e "$lock" ] && mkdir -p "$HOME/.zz-dele-auto" && mv "$lock" "$HOME/.zz-dele-auto/lf-lock-file_$(date +%y%m%d_%H%M%S).pid"
exit 0
