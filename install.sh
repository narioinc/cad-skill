#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="cad-skill"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "${SCRIPT_DIR}/SKILL.md" ]]; then
  echo "Error: SKILL.md not found in ${SCRIPT_DIR}" >&2
  exit 1
fi

MODE="copy"
ACTION="install"
FORCE=false
TARGETS=()
WORKSPACE_DIR=""

usage() {
  cat <<EOF
Install ${SKILL_NAME} for agentic CLI tools.

Usage:
  ./install.sh [OPTIONS] [TARGETS...]

Targets:
  --antigravity       ~/.gemini/config/skills/${SKILL_NAME}
  --claude            ~/.claude/skills/${SKILL_NAME}
  --codex             ~/.codex/skills/${SKILL_NAME}
  --gemini            ~/.gemini/skills/${SKILL_NAME}
  --agents            ~/.agents/skills/${SKILL_NAME}  (universal Agent Skills dir)
  --cursor            ~/.cursor/skills/${SKILL_NAME}
  --workspace [DIR]   <DIR>/.agents/skills/${SKILL_NAME} (default: current dir)
  --all               All global targets above

Options:
  --copy              Copy files into target dir (default; avoids CLI sandbox symlink blocks)
  --symlink           Symlink instead of copying (may be blocked by workspace sandboxes)
  --uninstall         Remove installed skill from selected targets
  --force             Overwrite existing non-symlink directory (implicit for --copy updates)
  --list              Show installation status across all global targets
  -h, --help          Show this help message

Examples:
  ./install.sh --antigravity
  ./install.sh --antigravity --claude --codex
  ./install.sh --all
  ./install.sh --workspace /path/to/my-project
  ./install.sh --uninstall --claude
EOF
}

target_path() {
  case "$1" in
    antigravity) echo "${HOME}/.gemini/config/skills/${SKILL_NAME}" ;;
    claude)      echo "${HOME}/.claude/skills/${SKILL_NAME}" ;;
    codex)       echo "${HOME}/.codex/skills/${SKILL_NAME}" ;;
    gemini)      echo "${HOME}/.gemini/skills/${SKILL_NAME}" ;;
    agents)      echo "${HOME}/.agents/skills/${SKILL_NAME}" ;;
    cursor)      echo "${HOME}/.cursor/skills/${SKILL_NAME}" ;;
    workspace)   echo "${WORKSPACE_DIR}/.agents/skills/${SKILL_NAME}" ;;
    *) echo "Unknown target: $1" >&2; exit 1 ;;
  esac
}

list_status() {
  printf "%-14s %-12s %s\n" "AGENT" "STATUS" "PATH"
  printf "%-14s %-12s %s\n" "-----" "------" "----"
  for name in antigravity claude codex gemini agents cursor; do
    local p
    p="$(target_path "$name")"
    if [[ -L "$p" ]]; then
      printf "%-14s %-12s %s -> %s\n" "$name" "symlinked" "$p" "$(readlink "$p")"
    elif [[ -d "$p" ]]; then
      printf "%-14s %-12s %s\n" "$name" "copied" "$p"
    else
      printf "%-14s %-12s %s\n" "$name" "not installed" "$p"
    fi
  done
}

install_target() {
  local name="$1"
  local dest
  dest="$(target_path "$name")"
  local parent
  parent="$(dirname "$dest")"

  if [[ "$ACTION" == "uninstall" ]]; then
    if [[ -L "$dest" ]]; then
      rm "$dest"
      echo "[removed]   ${name}: ${dest}"
    elif [[ -d "$dest" ]]; then
      rm -rf "$dest"
      echo "[removed]   ${name}: ${dest}"
    else
      echo "[skipped]   ${name}: not installed (${dest})"
    fi
    return
  fi

  if [[ "$MODE" == "symlink" ]]; then
    if [[ -e "$dest" && ! -L "$dest" ]]; then
      if [[ "$FORCE" == true ]]; then
        rm -rf "$dest"
      else
        echo "[skipped]   ${name}: ${dest} already exists (use --force to overwrite)" >&2
        return
      fi
    fi
    mkdir -p "$parent"
    ln -sfn "${SCRIPT_DIR}" "$dest"
    echo "[symlinked] ${name}: ${dest} -> ${SCRIPT_DIR}"
  else
    mkdir -p "$parent"
    if [[ -L "$dest" ]]; then
      rm "$dest"
    elif [[ -d "$dest" ]]; then
      rm -rf "$dest"
    fi
    mkdir -p "$dest"
    cp "${SCRIPT_DIR}/SKILL.md" "$dest/"
    cp -r "${SCRIPT_DIR}/references" "${SCRIPT_DIR}/templates" "$dest/"
    echo "[copied]    ${name}: ${dest}"
  fi
}

if [[ $# -eq 0 ]]; then
  usage
  echo ""
  list_status
  exit 0
fi

while [[ $# -gt 0 ]]; do
  case "$1" in
    --antigravity) TARGETS+=("antigravity"); shift ;;
    --claude)      TARGETS+=("claude"); shift ;;
    --codex)       TARGETS+=("codex"); shift ;;
    --gemini)      TARGETS+=("gemini"); shift ;;
    --agents)      TARGETS+=("agents"); shift ;;
    --cursor)      TARGETS+=("cursor"); shift ;;
    --all)         TARGETS+=(antigravity claude codex gemini agents cursor); shift ;;
    --workspace)
      TARGETS+=("workspace")
      if [[ $# -ge 2 && "${2}" != --* ]]; then
        WORKSPACE_DIR="$(cd "$2" && pwd)"
        shift 2
      else
        WORKSPACE_DIR="$(pwd)"
        shift
      fi
      ;;
    --copy)        MODE="copy"; shift ;;
    --symlink)     MODE="symlink"; shift ;;
    --uninstall)   ACTION="uninstall"; shift ;;
    --force)       FORCE=true; shift ;;
    --list)        list_status; exit 0 ;;
    -h|--help)     usage; exit 0 ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ ${#TARGETS[@]} -eq 0 ]]; then
  echo "Error: specify at least one target (e.g. --antigravity, --all, or --workspace)." >&2
  exit 1
fi

for t in "${TARGETS[@]}"; do
  install_target "$t"
done
