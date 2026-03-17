#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  scripts/transfer_projects.sh [--move|--copy] <source_path> [source_path ...]

Description:
  Переносит или копирует указанные директории проектов в ./projects.

Options:
  --move    Переместить (mv) проект в ./projects
  --copy    Скопировать (cp -a) проект в ./projects (по умолчанию)
  -h, --help  Показать справку

Examples:
  scripts/transfer_projects.sh --copy /path/to/MyApp /path/to/AnotherApp
  scripts/transfer_projects.sh --move /path/to/LegacyService
USAGE
}

MODE="copy"

if [[ $# -eq 0 ]]; then
  usage
  exit 1
fi

while [[ $# -gt 0 ]]; do
  case "$1" in
    --move)
      MODE="move"
      shift
      ;;
    --copy)
      MODE="copy"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      break
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
    *)
      break
      ;;
  esac
done

if [[ $# -lt 1 ]]; then
  echo "Нужно указать хотя бы один путь к проекту." >&2
  usage
  exit 1
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_DIR="$ROOT_DIR/projects"
LOG_FILE="$ROOT_DIR/projects_transfer.log"

mkdir -p "$TARGET_DIR"

timestamp() {
  date -u +"%Y-%m-%dT%H:%M:%SZ"
}

for src in "$@"; do
  if [[ ! -d "$src" ]]; then
    echo "[ERROR] '$src' не существует или не является директорией" >&2
    echo "$(timestamp) ERROR $src missing_or_not_directory" >> "$LOG_FILE"
    continue
  fi

  name="$(basename "$src")"
  dest="$TARGET_DIR/$name"

  if [[ -e "$dest" ]]; then
    echo "[ERROR] '$dest' уже существует, пропускаю '$src'" >&2
    echo "$(timestamp) ERROR $src destination_exists:$dest" >> "$LOG_FILE"
    continue
  fi

  if [[ "$MODE" == "move" ]]; then
    mv "$src" "$dest"
    action="moved"
  else
    cp -a "$src" "$dest"
    action="copied"
  fi

  echo "[OK] $action '$src' -> '$dest'"
  echo "$(timestamp) OK $action $src -> $dest" >> "$LOG_FILE"
done
