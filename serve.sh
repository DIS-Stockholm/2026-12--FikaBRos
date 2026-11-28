#!/usr/bin/env bash
# Local preview for FikaBRos.
# Usage:  ./serve.sh            (serves ./public on the first free port from 8000)
#         ./serve.sh 5500       (start looking from a different port)
#
# Uses live-server (auto-reloads the browser when you save a file) if Node.js
# is installed; otherwise falls back to Python's built-in web server
# (refresh the page yourself after saving).

set -euo pipefail
cd "$(dirname "$0")/public"

port="${1:-8000}"
port_in_use() {
  if command -v lsof >/dev/null 2>&1; then
    lsof -iTCP:"$1" -sTCP:LISTEN >/dev/null 2>&1
  else
    (exec 3<>"/dev/tcp/127.0.0.1/$1") >/dev/null 2>&1
  fi
}
while port_in_use "$port"; do port=$((port + 1)); done
url="http://localhost:$port"

open_browser() {
  sleep 1
  if command -v open >/dev/null 2>&1; then open "$url"          # macOS
  elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$url" # Linux
  fi >/dev/null 2>&1 || true
}

echo "FikaBRos running at $url  (Ctrl+C to stop)"

if command -v npx >/dev/null 2>&1; then
  # live-server opens the browser itself and reloads on every save
  exec npx --yes --loglevel=error live-server@1.2.2 --port="$port" --no-css-inject --quiet
elif command -v python3 >/dev/null 2>&1; then
  open_browser &
  exec python3 -m http.server "$port" --bind 127.0.0.1
else
  echo "Need either Node.js (npx) or Python 3 installed." >&2
  exit 1
fi
