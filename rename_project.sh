#/usr/bin/env bash
# Rename only in Python code files (src/ and tests/), no folders or pyproject changes.

set -euo pipefail

OLD_NAME="python_lab"
NEW_NAME="my_new_app"

mapfile -t FILES < <(find ./src ./tests -type f -name "*.py")

if [[ ${#FILES[@]} -eq 0 ]]; then
  echo "No .py files in src/ or tests/"
  exit 0
fi

echo "[2] change '${OLD_NAME}' -> '${NEW_NAME}' in python files"
printf "%s\0" "${FILES[@]}" | xargs -0 sed -i "s/\b${OLD_NAME}\b/${NEW_NAME}/g"
