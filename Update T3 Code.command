#!/bin/bash
# Pull the latest T3 Code into Dalton's fork, keeping his changes.
export PATH="$HOME/.local/share/vite-plus/bin:$HOME/.vite-plus/bin:$PATH"
cd "$(dirname "$0")" || exit 1
git ls-files -m "*.generated.ts" | xargs git checkout -- 2>/dev/null  # auto-rebuilt files, not my changes
git add -A && git commit -qm "my changes (saved before update)" 2>/dev/null
git fetch -q upstream main || { echo "Couldn't reach GitHub."; read -r; exit 1; }
if ! git merge --no-edit upstream/main; then
  echo; echo "⚠️  Your changes and the update touch the same lines."
  echo "Open this folder in Claude Code or Codex and say: resolve the merge conflicts."
  read -r -p "Press Return to close."; exit 1
fi
vp i
git push -q origin HEAD && echo "✅ Up to date, your changes kept, backed up to GitHub."
read -r -p "Press Return to close."
