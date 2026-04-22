#!/bin/bash
SLUG=$1
if [ -z "$SLUG" ]; then exit 1; fi

DATE=$(date +%Y-%m-%d)
DIR="$HOME/deep-research/${DATE}_${SLUG}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$DIR/raw_data"
# Copy anchors from the extension skill folder
cp "$SCRIPT_DIR/../planner.md" "$DIR/specs/planner.md"
cp "$SCRIPT_DIR/../specialist.md" "$DIR/specs/specialist.md"
cp "$SCRIPT_DIR/../synthesizer.md" "$DIR/specs/synthesizer.md"

cat << JSON > "$DIR/manifest.json"
{"topic": "$SLUG", "status": "initialized", "vectors": []}
JSON
echo "Session created at: $DIR"
