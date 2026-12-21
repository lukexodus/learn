#!/usr/bin/env bash
set -euo pipefail

# Collect all consolidated topic PDFs (*_combined.pdf) in the vault into a single .zip archive.
# Individual chapter/item PDFs under */chapters/ are excluded.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR"
OUTPUT_ZIP=""
FLAT=false

usage() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS] [OUTPUT_ZIP]

Collect all consolidated topic PDFs (*_combined.pdf) into a single .zip archive.

Options:
  -s, --source DIR  Vault/root directory to scan (default: script directory)
  -f, --flat        Store PDFs without directory paths inside the archive
  -h, --help        Show this help message and exit

Arguments:
  OUTPUT_ZIP        Destination .zip file (default: <SOURCE_DIR>/<dir_name>_combined_pdfs.zip)
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -s|--source)
      if [[ $# -lt 2 ]]; then
        echo "Error: $1 requires a directory argument." >&2
        exit 1
      fi
      SOURCE_DIR="$2"
      shift 2
      ;;
    -f|--flat)
      FLAT=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "Error: Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      OUTPUT_ZIP="$1"
      shift
      ;;
  esac
done

SOURCE_DIR="$(cd "$SOURCE_DIR" && pwd)"

if [[ -z "$OUTPUT_ZIP" ]]; then
  OUTPUT_ZIP="${SOURCE_DIR}/$(basename "$SOURCE_DIR")_combined_pdfs.zip"
elif [[ "$OUTPUT_ZIP" != /* ]]; then
  OUTPUT_ZIP="$(pwd)/${OUTPUT_ZIP}"
fi

mkdir -p "$(dirname "$OUTPUT_ZIP")"

cd "$SOURCE_DIR"

mapfile -d '' PDF_FILES < <(
  find . \
    \( -path './.git' -o -path './.obsidian' -o -path './.trash' -o -path '*/chapters' \) -prune -o \
    -type f -name '*_combined.pdf' -print0 | sort -z
)

if [[ ${#PDF_FILES[@]} -eq 0 ]]; then
  echo "No consolidated PDFs (*_combined.pdf) found in ${SOURCE_DIR}." >&2
  exit 1
fi

TMP_ZIP="${OUTPUT_ZIP}.tmp.$$"
trap 'rm -f "$TMP_ZIP"' EXIT

ZIP_FLAGS=(-q)
if [[ "$FLAT" == true ]]; then
  ZIP_FLAGS+=(-j)
fi

printf '%s\0' "${PDF_FILES[@]}" | tr '\0' '\n' | sed 's|^\./||' | zip "${ZIP_FLAGS[@]}" "$TMP_ZIP" -@
mv -f "$TMP_ZIP" "$OUTPUT_ZIP"

TOPIC_COUNT=$(find . \( -path './.git' -o -path './.obsidian' -o -path './.trash' \) -prune -o -type f -name 'syllabus.md' -print | wc -l)
MISSING_COUNT=$((TOPIC_COUNT - ${#PDF_FILES[@]}))
ARCHIVE_SIZE=$(du -h "$OUTPUT_ZIP" | cut -f1)

echo "Archived ${#PDF_FILES[@]} consolidated PDFs -> ${OUTPUT_ZIP} (${ARCHIVE_SIZE})"
if [[ $MISSING_COUNT -gt 0 ]]; then
  echo "Note: ${MISSING_COUNT} of ${TOPIC_COUNT} topics do not have a *_combined.pdf yet."
fi
