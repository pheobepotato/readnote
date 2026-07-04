#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${READNOTE_REPO_URL:-https://github.com/pheobepotato/readnote.git}"
INSTALL_DIR="${READNOTE_INSTALL_DIR:-$HOME/.readnote}"

echo "Installing Readnote into $INSTALL_DIR"

if [ -d "$INSTALL_DIR/.git" ]; then
  git -C "$INSTALL_DIR" pull --ff-only
else
  git clone "$REPO_URL" "$INSTALL_DIR"
fi

cd "$INSTALL_DIR"
npm install
npm run verify:extension

if [ ! -f ".env.local" ]; then
  cp .env.example .env.local
fi

cat <<EOF

Readnote is installed.

1. Start the local companion:
   cd "$INSTALL_DIR" && npm run companion

2. Open setup:
   http://127.0.0.1:8791/setup

3. Load the Chrome extension:
   - Open chrome://extensions
   - Enable Developer mode
   - Click Load unpacked
   - Select: $INSTALL_DIR/dist

   Tip: $INSTALL_DIR is a hidden folder (starts with ".").
   In the file picker, press Cmd+Shift+. (macOS) or Ctrl+H (Linux)
   to show hidden folders. Or just drag this folder from Finder.

EOF

# Auto-open the dist folder in Finder on macOS
if [[ "$OSTYPE" == "darwin"* ]]; then
  open "$INSTALL_DIR/dist" 2>/dev/null || true
fi

cat <<EOF
For a fork, run with:
READNOTE_REPO_URL=https://github.com/yourname/readnote.git bash install.sh
EOF
