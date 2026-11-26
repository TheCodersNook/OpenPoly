#!/usr/bin/env bash
# One-time setup (macOS, Linux, or Windows through WSL): checks the tools and installs the Python deps.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
say() { printf '%s\n' "$*"; }
need() { command -v "$1" >/dev/null 2>&1; }
if [ "$(uname)" = "Darwin" ]; then PKG="brew install"; else PKG="sudo apt install -y"; fi
missing=0
if need uv; then say "ok    uv"; else say "MISSING uv     -> curl -LsSf https://astral.sh/uv/install.sh | sh"; missing=1; fi
if need ffmpeg; then say "ok    ffmpeg"; else say "MISSING ffmpeg -> $PKG ffmpeg"; missing=1; fi
if need opencode || [ -x "$HOME/.opencode/bin/opencode" ]; then say "ok    opencode"
else say "note  opencode not installed -> curl -fsSL https://opencode.ai/install | bash   (then open a new terminal)"; fi
[ "$missing" = 0 ] || { say "Install the missing tools, then run ./setup.sh again."; exit 1; }
uv sync --project "$HERE" --quiet
"$HERE/cb" doctor
say ""
say "Ready. Try the built-in example:   ./cb demo --draft      (then ./cb demo for full quality)"
say "Make your own: run 'opencode' in this folder, pick a model with /models, then type:"
say "   /reel a guy builds a robot that does his chores        (9:16, 1080x1920)"
say "   /video two cats compete in a cooking contest           (16:9, 1920x1080)"
