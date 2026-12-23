#!/bin/sh
dire=$(cd "$(dirname "$0")" && pwd -P); exez="$dire/zig-out/bin/ws-webs-serv"
for proc in /proc/[0-9]*; do case "$(readlink "$proc/exe" 2>/dev/null)" in "$exez"|"$exez (deleted)") kill "${proc#/proc/}";; esac; done
exit 0
