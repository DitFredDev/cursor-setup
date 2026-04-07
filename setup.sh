#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
FORCE="${FORCE:-0}"

install_global() {
  echo "Installing global Cursor config..."

  mkdir -p ~/.cursor/rules ~/.cursor/skills

  for rule in "$SCRIPT_DIR/global/rules/"*.mdc; do
    [ -f "$rule" ] || continue
    dest="$HOME/.cursor/rules/$(basename "$rule")"
    if [ ! -f "$dest" ] || [ "$FORCE" = "1" ]; then
      cp "$rule" "$dest"
      echo "  Installed rule: $(basename "$rule")"
    else
      echo "  Skipped (exists): $(basename "$rule")"
    fi
  done

  for skill_dir in "$SCRIPT_DIR/global/skills/"*/; do
    [ -d "$skill_dir" ] || continue
    name=$(basename "$skill_dir")
    dest="$HOME/.cursor/skills/$name"
    if [ ! -d "$dest" ] || [ "$FORCE" = "1" ]; then
      rm -rf "$dest"
      mkdir -p "$dest"
      cp -r "$skill_dir"* "$dest/"
      echo "  Installed skill: $name"
    else
      echo "  Skipped (exists): $name"
    fi
  done

  echo ""
  echo "Global setup complete."
  echo "  Rules: ~/.cursor/rules/"
  echo "  Skills: ~/.cursor/skills/"
}

init_project() {
  local target="${1:-.}"
  target="$(cd "$target" 2>/dev/null && pwd || echo "$target")"

  echo "Initializing project at $target..."

  mkdir -p "$target/.cursor/rules" "$target/.cursor/skills"

  if [ -d "$SCRIPT_DIR/project-template/.cursor/rules" ]; then
    for f in "$SCRIPT_DIR/project-template/.cursor/rules/"*; do
      [ -f "$f" ] || continue
      dest="$target/.cursor/rules/$(basename "$f")"
      if [ ! -f "$dest" ] || [ "$FORCE" = "1" ]; then
        cp "$f" "$dest"
        echo "  Installed: .cursor/rules/$(basename "$f")"
      else
        echo "  Skipped (exists): .cursor/rules/$(basename "$f")"
      fi
    done
  fi

  mcp_src="$SCRIPT_DIR/project-template/.cursor/mcp.json"
  mcp_dest="$target/.cursor/mcp.json"
  if [ -f "$mcp_src" ]; then
    if [ ! -f "$mcp_dest" ] || [ "$FORCE" = "1" ]; then
      cp "$mcp_src" "$mcp_dest"
      echo "  Installed: .cursor/mcp.json"
    else
      echo "  Skipped (exists): .cursor/mcp.json"
    fi
  fi

  if [ -f "$SCRIPT_DIR/project-template/.gitignore-additions" ]; then
    touch "$target/.gitignore"
    while IFS= read -r line; do
      [ -z "$line" ] && continue
      grep -qxF "$line" "$target/.gitignore" 2>/dev/null || echo "$line" >> "$target/.gitignore"
    done < "$SCRIPT_DIR/project-template/.gitignore-additions"
    echo "  Updated: .gitignore"
  fi

  echo ""
  echo "Project initialized."
  echo "  Edit .cursor/rules/project-conventions.mdc to add your project details."
}

usage() {
  echo "Cursor AI Portable Workspace Setup"
  echo ""
  echo "Usage:"
  echo "  ./setup.sh --global              Install global rules + skills to ~/.cursor/"
  echo "  ./setup.sh --project [path]      Init project template at path (default: current dir)"
  echo "  ./setup.sh --all [project-path]  Both global + project"
  echo "  ./setup.sh --force --global      Overwrite existing global files"
  echo "  ./setup.sh --force --all [path]  Overwrite everything"
  echo ""
  echo "Options:"
  echo "  --force    Overwrite existing files instead of skipping"
  echo "  --help     Show this help"
}

action=""
project_path=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --force)
      FORCE=1
      shift
      ;;
    --global)
      action="global"
      shift
      ;;
    --project)
      action="project"
      shift
      if [[ $# -gt 0 && ! "$1" =~ ^-- ]]; then
        project_path="$1"
        shift
      fi
      ;;
    --all)
      action="all"
      shift
      if [[ $# -gt 0 && ! "$1" =~ ^-- ]]; then
        project_path="$1"
        shift
      fi
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1"
      usage
      exit 1
      ;;
  esac
done

case "$action" in
  global)
    install_global
    ;;
  project)
    init_project "${project_path:-.}"
    ;;
  all)
    install_global
    echo ""
    init_project "${project_path:-.}"
    ;;
  *)
    usage
    ;;
esac
