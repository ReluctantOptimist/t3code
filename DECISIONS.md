# Dalton's T3 Code fork — decisions

- Run from source (`vp run dev:desktop` via "Open T3 Code.command"), not a .dmg: a packaged build auto-updates to the official release and would wipe my changes.
- Updates = merge `upstream/main` into my `main` (no rebase), so nothing ever needs a force-push. Use "Update T3 Code.command".
- Lives in ~/Developer/t3code (no spaces in the path; native terminal module builds can choke on spaces).
- My copy has its own dock icon (ChatGPT, Dec 9): replaced assets/dev/blueprint-macos-1024.png, so it never looks like the official T3 Code. If an update ever conflicts on that file, keep mine.
