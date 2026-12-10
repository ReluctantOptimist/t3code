#!/bin/bash
# Run Dalton's T3 Code from source (auto-update to official stays off this way).
export PATH="$HOME/.local/share/vite-plus/bin:$HOME/.vite-plus/bin:$PATH"
cd "$(dirname "$0")" && vp run dev:desktop
