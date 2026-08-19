#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Usage: ./install.sh [program ...]
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
programs=("$@")

if [ ${#programs[@]} -eq 0 ]; then
  for dir in "$repo"/*/; do
    programs+=("$(basename "$dir")")
  done
fi

for program in "${programs[@]}"; do
  src_dir="$repo/$program"
  if [ ! -d "$src_dir" ]; then
    echo "no such program: $program" >&2
    exit 1
  fi

  # every file in the program dir maps to the same relative path under $HOME
  while IFS= read -r -d '' src; do
    rel="${src#"$src_dir"/}"
    dest="$HOME/$rel"

    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      echo "ok      $rel"
      continue
    fi

    mkdir -p "$(dirname "$dest")"
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      mv "$dest" "$dest.bak"
      echo "backup  $rel → $rel.bak"
    fi

    ln -s "$src" "$dest"
    echo "link    $rel"
  done < <(find "$src_dir" -type f -print0)
done
