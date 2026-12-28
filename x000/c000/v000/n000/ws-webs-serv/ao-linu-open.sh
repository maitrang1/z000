#!/bin/sh
dire=$(cd "$(dirname "$0")" && pwd -P); exez="$dire/zig-out/bin/ws-webs-serv"; base=${dire%/z000/*}; [ -d "$base/.z000-data" ] && export HOME="$base"
for proc in /proc/[0-9]*; do case "$(readlink "$proc/exe" 2>/dev/null)" in "$exez"|"$exez (deleted)") exit 0;; esac; done
nohup setsid "$exez" "$@" >/dev/null 2>&1 &
