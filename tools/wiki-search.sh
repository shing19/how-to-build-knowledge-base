#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: wiki-search.sh <topic-slug> <query> [scope]" >&2
  echo "scope: wiki | raw | all (default: all)" >&2
  exit 1
fi

TOPIC_SLUG="$1"
QUERY="$2"
SCOPE="${3:-all}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TOPIC_DIR="$ROOT/topics/$TOPIC_SLUG"

if [[ ! -d "$TOPIC_DIR" ]]; then
  echo "Topic not found: $TOPIC_DIR" >&2
  exit 1
fi

search_dir() {
  local label="$1"
  local dir="$2"
  if [[ -d "$dir" ]]; then
    echo "## $label"
    rg -n --ignore-case --glob '*.md' --glob '*.html' -- "$QUERY" "$dir" || true
    echo
  fi
}

case "$SCOPE" in
  wiki)
    search_dir "wiki" "$TOPIC_DIR/wiki"
    ;;
  raw)
    search_dir "raw" "$TOPIC_DIR/raw"
    ;;
  all)
    search_dir "wiki" "$TOPIC_DIR/wiki"
    search_dir "raw" "$TOPIC_DIR/raw"
    ;;
  *)
    echo "Unknown scope: $SCOPE" >&2
    exit 1
    ;;
esac
