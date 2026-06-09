#!/bin/bash
REPO="$(basename $(git rev-parse --show-toplevel))"
echo "═══════════════════════════════════════"
echo "  Notebook Agent - $REPO"
echo "  Dashboard: http://localhost:8080"
echo "═══════════════════════════════════════"
find . -not -path './node_modules/*' -not -path './.git/*' -maxdepth 3 -type f | head -30
npm test 2>/dev/null || cargo check 2>/dev/null || pytest 2>/dev/null || echo "  Done"
