#!/bin/sh
dire=$(cd "$(dirname "$0")" && pwd -P); dest="$HOME/.claude/skills"; link="$dest/cc-code"
[ "$(readlink -f "$link")" = "$dire" ] && { echo "ok: already linked $link"; exit 0; }
[ -e "$link" ] || [ -L "$link" ] && { echo "blocked: $link points elsewhere; move it to zz-dele-auto, rerun" >&2; exit 4; }
mkdir -p "$dest" && ln -s "$dire" "$link" && echo "ok: linked $link > $dire"
