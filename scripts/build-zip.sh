#!/usr/bin/env bash
# Builds dist/qa-test-docs-<version>.zip for upload to claude.ai / ChatGPT.
# The archive has the skill folder at the top level (evals/ live in the repo root, not in the skill).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL=qa-test-docs
SRC="$ROOT/skills/$SKILL"

VERSION="$(sed -n 's/^  version: "\(.*\)"$/\1/p' "$SRC/SKILL.md" | head -1)"
if [ -z "$VERSION" ]; then
  echo "Could not read metadata.version from $SRC/SKILL.md" >&2
  exit 1
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/$SKILL" "$ROOT/dist"
cp "$SRC/SKILL.md" "$TMP/$SKILL/"
cp -R "$SRC/references" "$TMP/$SKILL/"
# Restrictive permissions can make an uploaded skill unavailable.
find "$TMP/$SKILL" -type d -exec chmod 755 {} +
find "$TMP/$SKILL" -type f -exec chmod 644 {} +

OUT="$ROOT/dist/$SKILL-$VERSION.zip"
rm -f "$OUT"
(cd "$TMP" && zip -rqX "$OUT" "$SKILL" -x '*.DS_Store')

echo "Built $OUT"
unzip -l "$OUT"
