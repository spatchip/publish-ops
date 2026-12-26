#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SOURCE_SKILLS_DIR="${REPO_ROOT}/skills"

TARGET_DIR=""
DRY_RUN=false
ASSUME_YES=false

usage() {
  cat <<'EOF'
Usage: install_skills.sh [OPTIONS]

Copy the packaged skills into a local skills directory without modifying
existing skills unless explicitly confirmed.

Options:
  -t, --target DIR   Destination skills directory (required unless --dry-run)
  -n, --dry-run      Preview actions without copying any files
  -y, --yes          Overwrite existing skill directories without prompting
  -h, --help         Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -t|--target)
      if [[ $# -lt 2 ]]; then
        echo "Error: --target requires a directory path." >&2
        exit 1
      fi
      TARGET_DIR="$2"
      shift 2
      ;;
    -n|--dry-run)
      DRY_RUN=true
      shift
      ;;
    -y|--yes)
      ASSUME_YES=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ -z "${TARGET_DIR}" ]]; then
  if [[ "${DRY_RUN}" == true ]]; then
    TARGET_DIR="${REPO_ROOT}/installed-skills"
  else
    echo "Error: Please specify a destination directory with --target DIR." >&2
    usage >&2
    exit 1
  fi
fi

if [[ ! -d "${SOURCE_SKILLS_DIR}" ]]; then
  echo "Error: Source skills directory not found: ${SOURCE_SKILLS_DIR}" >&2
  exit 1
fi

echo "Source skills directory: ${SOURCE_SKILLS_DIR}"
echo "Target skills directory: ${TARGET_DIR}"
if [[ "${DRY_RUN}" == true ]]; then
  echo "Mode: dry-run (no files will be created or modified)"
fi
echo ""

if [[ "${DRY_RUN}" == false ]]; then
  mkdir -p "${TARGET_DIR}"
fi

installed=0
skipped=0

for skill_path in "${SOURCE_SKILLS_DIR}"/*; do
  [[ -d "${skill_path}" ]] || continue
  skill_name="$(basename "${skill_path}")"
  dest_path="${TARGET_DIR}/${skill_name}"

  if [[ ! -f "${skill_path}/SKILL.md" ]]; then
    echo "[SKIP] ${skill_name}: missing SKILL.md"
    skipped=$((skipped + 1))
    continue
  fi

  if [[ -e "${dest_path}" ]]; then
    if [[ "${DRY_RUN}" == true ]]; then
      echo "[WOULD PROMPT] ${skill_name}: already exists at ${dest_path}"
      skipped=$((skipped + 1))
      continue
    fi

    if [[ "${ASSUME_YES}" == false ]]; then
      read -r -p "Skill '${skill_name}' already exists at ${dest_path}. Overwrite? [y/N] " reply
      case "${reply}" in
        [yY]|[yY][eE][sS])
          ;;
        *)
          echo "[SKIP] ${skill_name}: kept existing copy"
          skipped=$((skipped + 1))
          continue
          ;;
      esac
    fi

    rm -rf "${dest_path}"
  fi

  if [[ "${DRY_RUN}" == true ]]; then
    echo "[WOULD INSTALL] ${skill_name} -> ${dest_path}"
  else
    cp -R "${skill_path}" "${dest_path}"
    echo "[INSTALLED] ${skill_name} -> ${dest_path}"
  fi
  installed=$((installed + 1))
done

echo ""
echo "Summary: ${installed} installed/planned, ${skipped} skipped."
