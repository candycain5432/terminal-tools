#!/usr/bin/env bash
#
#   install.sh: put the tools on your PATH
#
#     ./install.sh          symlink them into ~/.local/bin (a `git pull` then updates them)
#     ./install.sh --copy   copy them instead
#
#   Set BIN=/some/dir to install somewhere else.
#
set -euo pipefail

here="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
bin="${BIN:-$HOME/.local/bin}"
mode=link
[[ ${1:-} == --copy ]] && mode=copy

mkdir -p "$bin"
for tool in ytdl-tui timelapse timelapse-tui; do
  dest="$bin/$tool"
  # keep a copy of anything already there that isn't ours
  if [[ -e $dest && ! -L $dest ]] && ! cmp -s "$here/$tool" "$dest"; then
    mv "$dest" "$dest.bak"
    echo "  · kept your old $tool as $dest.bak"
  fi
  if [[ $mode == link ]]; then
    ln -sfn "$here/$tool" "$dest"
  else
    rm -f "$dest"
    install -m 755 "$here/$tool" "$dest"
  fi
  echo "  ✓ $tool → $dest"
done

case ":$PATH:" in
  *":$bin:"*) ;;
  *) echo "  ! $bin isn't on your PATH yet. Add it in your shell config." ;;
esac

for cmd in python3 ffmpeg yt-dlp; do
  command -v "$cmd" >/dev/null || echo "  ! $cmd isn't installed (Arch: sudo pacman -S ${cmd/python3/python})"
done
