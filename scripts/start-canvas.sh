#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CALLER_DIR="$PWD"
PORT="${CANVAS_STUDIO_PORT:-${COWART_PORT:-43218}}"
PROJECT_DIR="${CANVAS_STUDIO_PROJECT_DIR:-${COWART_PROJECT_DIR:-${1:-$CALLER_DIR}}}"
CANVAS_DIR="${CANVAS_STUDIO_CANVAS_DIR:-${COWART_CANVAS_DIR:-$PROJECT_DIR/canvas-studio}}"

export CANVAS_STUDIO_PROJECT_DIR="$PROJECT_DIR"
export CANVAS_STUDIO_CANVAS_DIR="$CANVAS_DIR"
export COWART_PROJECT_DIR="$PROJECT_DIR"
export COWART_CANVAS_DIR="$CANVAS_DIR"

cd "$ROOT_DIR"

if [ ! -d node_modules ] || [ ! -x node_modules/.bin/vite ]; then
  npm install
fi

echo "Canvas Studio: http://127.0.0.1:${PORT}"
echo "Canvas Studio data: ${CANVAS_DIR}/pages/<page-id>/canvas-studio-canvas.json"
echo "Canvas Studio page assets: ${CANVAS_DIR}/pages/<page-id>/assets -> http://127.0.0.1:${PORT}/page-assets/<page-id>/"
exec npm run dev -- --host 127.0.0.1 --port "$PORT"
