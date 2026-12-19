#!/usr/bin/env bash
set -euo pipefail

TOOL="all"
PROJECT=""
DRY_RUN=0

usage() {
  cat <<'EOF'
Install portable skills from ./skills into Claude Code, Codex, Gemini CLI, and Antigravity.

Usage:
  ./scripts/install.sh [--tool all|claude|codex|gemini|antigravity] [--project <repo-path>] [--dry-run]

Examples:
  ./scripts/install.sh
  ./scripts/install.sh --tool claude
  ./scripts/install.sh --project /path/to/repo
  ./scripts/install.sh --dry-run
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --tool)
      TOOL="${2:-}"
      shift 2
      ;;
    --project)
      PROJECT="${2:-}"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

case "$TOOL" in
  all|claude|codex|gemini|antigravity) ;;
  *)
    echo "Invalid --tool value: $TOOL (expected all, claude, codex, gemini, or antigravity)" >&2
    exit 1
    ;;
esac

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILLS_SRC="$REPO_ROOT/skills"

if [ ! -d "$SKILLS_SRC" ]; then
  echo "Skills directory not found: $SKILLS_SRC" >&2
  exit 1
fi

SKILL_DIRS=()
for dir in "$SKILLS_SRC"/*/; do
  if [ -f "${dir}SKILL.md" ]; then
    SKILL_DIRS+=("$dir")
  fi
done

if [ "${#SKILL_DIRS[@]}" -eq 0 ]; then
  echo "No skills containing SKILL.md found in $SKILLS_SRC" >&2
  exit 1
fi

TARGETS=()
if [ -n "$PROJECT" ]; then
  PROJECT_PATH="$(cd "$PROJECT" && pwd)"
  case "$TOOL" in
    claude) TARGETS+=("$PROJECT_PATH/.claude/skills") ;;
    codex|gemini|antigravity) TARGETS+=("$PROJECT_PATH/.agents/skills") ;;
    all)
      TARGETS+=("$PROJECT_PATH/.claude/skills")
      TARGETS+=("$PROJECT_PATH/.agents/skills")
      ;;
  esac
else
  case "$TOOL" in
    claude) TARGETS+=("$HOME/.claude/skills") ;;
    codex) TARGETS+=("$HOME/.codex/skills") ;;
    gemini) TARGETS+=("$HOME/.gemini/skills") ;;
    antigravity) TARGETS+=("$HOME/.gemini/config/skills") ;;
    all)
      TARGETS+=("$HOME/.claude/skills")
      TARGETS+=("$HOME/.codex/skills")
      TARGETS+=("$HOME/.gemini/skills")
      TARGETS+=("$HOME/.gemini/config/skills")
      ;;
  esac
fi

for dst in "${TARGETS[@]}"; do
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] Would copy ${#SKILL_DIRS[@]} skills to $dst"
    continue
  fi

  mkdir -p "$dst"
  for dir in "${SKILL_DIRS[@]}"; do
    name="$(basename "$dir")"
    rm -rf "$dst/$name"
    cp -R "${dir%/}" "$dst/$name"
  done
  echo "Installed ${#SKILL_DIRS[@]} skills to $dst"
done
