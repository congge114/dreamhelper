#!/usr/bin/env bash
# DreamHelper 1-Step Local Installer (macOS / Linux)
# Installs skills/dreamhelper into ~/.agents/skills/ and detected AI coding agents.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SRC_SKILL="${REPO_ROOT}/skills/dreamhelper"

if [[ ! -f "${SRC_SKILL}/SKILL.md" ]]; then
  echo "❌ Could not find skills/dreamhelper/SKILL.md at: ${SRC_SKILL}" >&2
  exit 1
fi

DRY_RUN=0
INSTALL_ALL=0
PROJECT_DIR=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --all)
      INSTALL_ALL=1
      shift
      ;;
    --project)
      PROJECT_DIR="${2:-}"
      if [[ -z "${PROJECT_DIR}" ]]; then
        echo "❌ --project requires a target folder path." >&2
        exit 1
      fi
      shift 2
      ;;
    -h|--help)
      cat <<'USAGE'
DreamHelper Installer (macOS / Linux)

Usage:
  bash scripts/install.sh                  # Global install (universal ~/.agents + detected tools)
  bash scripts/install.sh --all            # Global install into ALL supported tool folders
  bash scripts/install.sh --project <dir>  # Install into a specific project folder
  bash scripts/install.sh --dry-run        # Preview target paths without writing files
USAGE
      exit 0
      ;;
    *)
      echo "❌ Unknown option: $1 (use --help for usage)" >&2
      exit 1
      ;;
  esac
done

install_to_skills_root() {
  local skills_root="$1"
  local label="$2"
  local dest="${skills_root}/dreamhelper"

  # Safety check: destination must explicitly end with /skills/dreamhelper
  case "${dest}" in
    */skills/dreamhelper) ;;
    *)
      echo "❌ Safety abort: unexpected destination ${dest}" >&2
      exit 1
      ;;
  esac

  if [[ "${DRY_RUN}" -eq 1 ]]; then
    echo "  [dry-run] Would install -> ${dest} (${label})"
    return 0
  fi

  mkdir -p "${skills_root}"
  rm -rf "${dest}"
  cp -R "${SRC_SKILL}" "${dest}"
  echo "  ✅ Installed -> ${dest} (${label})"
}

echo "✨ Installing DreamHelper..."

if [[ -n "${PROJECT_DIR}" ]]; then
  if [[ ! -d "${PROJECT_DIR}" ]]; then
    echo "❌ Project directory does not exist: ${PROJECT_DIR}" >&2
    exit 1
  fi
  TARGET_PROJECT="$(cd "${PROJECT_DIR}" && pwd)"
  install_to_skills_root "${TARGET_PROJECT}/.agents/skills" "Project universal (.agents)"
  if [[ -d "${TARGET_PROJECT}/.claude" || "${INSTALL_ALL}" -eq 1 ]]; then
    install_to_skills_root "${TARGET_PROJECT}/.claude/skills" "Project Claude Code"
  fi
else
  # Always install to universal ~/.agents/skills
  install_to_skills_root "${HOME}/.agents/skills" "Universal Agent Skills standard"

  # Detect or install all major coding agents
  if [[ -d "${HOME}/.codex" || "${INSTALL_ALL}" -eq 1 ]]; then
    install_to_skills_root "${HOME}/.codex/skills" "OpenAI Codex"
  fi
  if [[ -d "${HOME}/.claude" || "${INSTALL_ALL}" -eq 1 ]]; then
    install_to_skills_root "${HOME}/.claude/skills" "Claude Code"
  fi
  if [[ -d "${HOME}/.gemini/config" || "${INSTALL_ALL}" -eq 1 ]]; then
    install_to_skills_root "${HOME}/.gemini/config/skills" "Antigravity"
  fi
  if [[ -d "${HOME}/.cursor" || "${INSTALL_ALL}" -eq 1 ]]; then
    install_to_skills_root "${HOME}/.cursor/skills" "Cursor"
  fi
  if [[ -d "${HOME}/.gemini" || "${INSTALL_ALL}" -eq 1 ]]; then
    install_to_skills_root "${HOME}/.gemini/skills" "Gemini CLI"
  fi
fi

echo ""
echo "🎉 Done! / 安装完成！"
echo "   Open your AI coding tool and just talk naturally (or mention 'dreamhelper', '/dreamhelper', or '\$dreamhelper')."
echo "   现在打开你的 AI 工具，直接用大白话聊你的想法即可（也可以输入 dreamhelper、/dreamhelper 或 \$dreamhelper 唤醒）。"
