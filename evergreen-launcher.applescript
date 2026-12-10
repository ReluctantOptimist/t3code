-- Dalton: Dock launcher for Evergreen (his T3 Code fork).
-- Already running -> bring it forward. Not running -> clear any stale dev server and start fresh.
-- The [x] brackets in the patterns stop pgrep/pkill from matching this script's own shell.
set isRunning to (do shell script "pgrep -f '[.]electron-runtime/.*/MacOS/Electro[n] --t3code-dev-root' >/dev/null && echo yes || echo no")
if isRunning is "yes" then
	tell application id "com.t3tools.t3code.dev.t3code" to activate
else
	do shell script "pkill -f 'scripts/dev-runner[.]ts dev:desktop'; pkill -f 'vp run dev[:]desktop'; true"
	do shell script "open \"$HOME/Developer/t3code/Open Evergreen.command\""
end if
