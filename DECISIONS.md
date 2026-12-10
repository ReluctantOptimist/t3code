# Dalton's T3 Code fork — decisions

- Run from source (`vp run dev:desktop` via "Open T3 Code.command"), not a .dmg: a packaged build auto-updates to the official release and would wipe my changes.
- Updates = merge `upstream/main` into my `main` (no rebase), so nothing ever needs a force-push. Use "Update T3 Code.command".
- Lives in ~/Developer/t3code (no spaces in the path; native terminal module builds can choke on spaces).
- Renamed to "Evergreen" (Dec 10): APP_BASE_NAME in DesktopEnvironment.ts, APP_DISPLAY_NAME in electron-launcher.mjs, fallback in web branding.ts. Icon = pine of stacked chevrons in assets/dev/blueprint-macos-1024.png. Saved data folder (t3code-dev) unchanged. If an update conflicts on these lines or that file, keep mine.
