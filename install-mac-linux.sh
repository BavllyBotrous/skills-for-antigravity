#!/usr/bin/env bash
# 1-Click macOS & Linux Installer for the 13 Global Antigravity Agent Skills Bundle.
# Copies all 13 skills into:
#   - ~/.gemini/config/skills/       (Official Antigravity global discovery directory)
#   - ~/.gemini/antigravity/skills/  (Local Antigravity mirror)
# Optional flags:
#   --workspace /path/to/project     Also copy into <project>/.agents/skills/
#   --enable-rule                    Append an always-on council reminder to ~/.gemini/config/GEMINI.md

set -euo pipefail

BUNDLE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SKILLS="${BUNDLE_DIR}/skills"
WORKSPACE_PATH=""
ENABLE_RULE=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --workspace)
      WORKSPACE_PATH="$2"
      shift 2
      ;;
    --enable-rule)
      ENABLE_RULE=1
      shift
      ;;
    *)
      echo "Unknown option: $1"
      echo "Usage: ./install-mac-linux.sh [--workspace /path/to/project] [--enable-rule]"
      exit 1
      ;;
  esac
done

if [[ ! -d "${SOURCE_SKILLS}" ]]; then
  echo "Error: Could not find 'skills/' directory at ${SOURCE_SKILLS}" >&2
  exit 1
fi

TARGETS=(
  "${HOME}/.gemini/config/skills"
  "${HOME}/.gemini/antigravity/skills"
)

if [[ -n "${WORKSPACE_PATH}" ]]; then
  TARGETS+=("${WORKSPACE_PATH%/}/.agents/skills")
fi

for TARGET in "${TARGETS[@]}"; do
  mkdir -p "${TARGET}"
  echo "[+] Installing 13 global skills into: ${TARGET}"
  for SKILL_PATH in "${SOURCE_SKILLS}"/*/; do
    SKILL_NAME="$(basename "${SKILL_PATH}")"
    rm -rf "${TARGET:?}/${SKILL_NAME}"
    cp -R "${SKILL_PATH}" "${TARGET}/${SKILL_NAME}"
    echo "    Installed: ${SKILL_NAME}"
  done
done

if [[ "${ENABLE_RULE}" -eq 1 ]]; then
  GEMINI_MD="${HOME}/.gemini/config/GEMINI.md"
  mkdir -p "$(dirname "${GEMINI_MD}")"
  MARKER="<!-- project-skills-council-rule -->"
  if ! grep -qF "${MARKER}" "${GEMINI_MD}" 2>/dev/null; then
    cat << 'EOF' >> "${GEMINI_MD}"

<!-- project-skills-council-rule -->
## Global Skills Council Policy
At the start of any new project, UI/UX task, website audit, marketing/CRO/SEO/AEO task, automation workflow, 3D experience, or architecture task, proactively consult `project-skills-council` and activate the matching installed global skills.
<!-- /project-skills-council-rule -->
EOF
    echo "[+] Added always-on Project Skills Council policy to ${GEMINI_MD}"
  fi
fi

echo ""
echo "============================================================"
echo " SUCCESS! All 13 Antigravity skills are installed globally."
echo "============================================================"
echo " - Open a new conversation in Google Antigravity."
echo " - Type /project-skills-council or let Antigravity activate skills automatically."
echo " - For optional MCP setup (n8n-mcp, mempalace), see mcp_config.example.json & README.md."
