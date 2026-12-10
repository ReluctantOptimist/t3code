#!/bin/bash
# Run Evergreen (Dalton's T3 Code fork) from source (auto-update to official stays off this way).
export PATH="$HOME/.local/share/vite-plus/bin:$HOME/.vite-plus/bin:$PATH"
cd "$(dirname "$0")" && vp run dev:desktop
