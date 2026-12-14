#!/usr/bin/env sh
set -eu

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

install_file() {
  src="$ROOT/$1"
  dst="$2"
  mkdir -p "$(dirname "$dst")"
  cp -f "$src" "$dst"
  printf 'Installed %s -> %s\n' "$1" "$dst"
}

install_file "GEMINI.md" "$HOME/.gemini/GEMINI.md"
install_file "CLAUDE.md" "$HOME/.claude/CLAUDE.md"
install_file "AGENTS.md" "$HOME/.codex/AGENTS.md"

if [ -d "$HOME/.gemini/antigravity" ]; then
  install_file "GEMINI.md" "$HOME/.gemini/antigravity/gemini.md"
fi

for dir in "$HOME/.hermes" "$HOME/.config/opencode" "$HOME/.agents"; do
  if [ -d "$dir" ]; then
    install_file "AGENTS.md" "$dir/AGENTS.md"
  fi
done
