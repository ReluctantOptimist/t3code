# Dalton's T3 Code fork — decisions

- Run from source (`vp run dev:desktop` via "Open Evergreen.command"), not a .dmg: a packaged build auto-updates to the official release and would wipe my changes.
- Updates = merge `upstream/main` into my `main` (no rebase), so nothing ever needs a force-push. Use "Update Evergreen.command".
- Lives in ~/Developer/t3code (no spaces in the path; native terminal module builds can choke on spaces).
- Renamed to "Evergreen" (Dec 10): APP_BASE_NAME in DesktopEnvironment.ts, APP_DISPLAY_NAME in electron-launcher.mjs, fallback in web branding.ts. Icon (Dalton's own design) in assets/dev/blueprint-macos-1024.png. Logo in apps/web/src/assets/evergreen-logo(-dark).png via components/EvergreenLogo.tsx, used in the sidebar and sign-in page. Saved data folder (t3code-dev) unchanged. If an update conflicts on these, keep mine.
- Dock icon = ~/Applications/Evergreen.app, an AppleScript launcher built from evergreen-launcher.applescript (osacompile + icon-dev.icns): activates Evergreen if running, else starts it via "Open Evergreen.command". Never pin .electron-runtime/*.app directly — it only works while the dev server is already running.
