#!/usr/bin/env sh
set -eu

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/../skills"

TARGET_TOOL="cursor"
PROJECT_DIR=""

usage() {
  cat <<'EOF'
Usage:
  ./scripts/install.sh [--cursor|--claude|--agents] [--project <repo-dir>] <skill-name...|all>

Available skills:
  intention-page
  transcript-decisions
  grill-intention
  agentic-spike
  layered-review
  lock-three-doors
  all
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --cursor) TARGET_TOOL="cursor"; shift ;;
    --claude) TARGET_TOOL="claude"; shift ;;
    --agents) TARGET_TOOL="agents"; shift ;;
    --project)
      [ $# -ge 2 ] || { echo "Error: --project requires a directory" >&2; exit 1; }
      PROJECT_DIR="$2"
      shift 2
      ;;
    -h|--help) usage; exit 0 ;;
    --) shift; break ;;
    -*) echo "Unknown flag: $1" >&2; usage >&2; exit 1 ;;
    *) break ;;
  esac
done

[ $# -ge 1 ] || { usage >&2; exit 1; }

case "$TARGET_TOOL" in
  cursor) SUBDIR=".cursor/skills" ;;
  claude) SUBDIR=".claude/skills" ;;
  agents) SUBDIR=".agents/skills" ;;
esac

if [ -n "$PROJECT_DIR" ]; then
  DEST_ROOT="$PROJECT_DIR/$SUBDIR"
else
  DEST_ROOT="$HOME/$SUBDIR"
fi

mkdir -p "$DEST_ROOT"

install_one() {
  skill="$1"
  if [ ! -d "$SKILLS_SRC/$skill" ]; then
    echo "Error: unknown skill '$skill'" >&2
    exit 1
  fi
  rm -rf "${DEST_ROOT:?}/$skill"
  cp -R "$SKILLS_SRC/$skill" "$DEST_ROOT/$skill"
  echo "Installed $skill -> $DEST_ROOT/$skill"
}

for arg in "$@"; do
  if [ "$arg" = "all" ]; then
    for d in "$SKILLS_SRC"/*; do
      [ -d "$d" ] && install_one "$(basename "$d")"
    done
  else
    install_one "$arg"
  fi
done
