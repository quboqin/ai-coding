#!/bin/bash
# Script to split guide-new.md into separate chapter files

GUIDE_FILE="/Users/qinqubo/magic/vibe-coding/ai-coding/guide-new.md"
DOCS_DIR="/Users/qinqubo/magic/vibe-coding/ai-coding/docs"

echo "Splitting guide-new.md into chapter files..."

# Extract Chapter 2 (lines 457-1683)
sed -n '457,1683p' "$GUIDE_FILE" > "$DOCS_DIR/02-claude-code-modules.md"
echo "✓ Chapter 2 created"

# Extract Chapter 3 (lines 1684-2700 approximately)
sed -n '1684,2700p' "$GUIDE_FILE" > "$DOCS_DIR/03-bmad-framework.md"
echo "✓ Chapter 3 created"

# Extract Chapter 4 (lines 2701-3779)
sed -n '2701,3779p' "$GUIDE_FILE" > "$DOCS_DIR/04-spec-kit.md"
echo "✓ Chapter 4 created"

echo "Extraction complete! Chapters 2-4 have been created in $DOCS_DIR"
