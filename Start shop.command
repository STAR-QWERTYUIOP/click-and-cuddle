#!/bin/bash
# Double-click to open the shop at http://localhost:8000. Close this window to stop it.
cd "$(dirname "$0")" || exit 1
P=8000; while nc -z 127.0.0.1 $P 2>/dev/null; do P=$((P+1)); done
echo "Shop: http://localhost:$P  (close this window to stop)"
(sleep 2; open "http://localhost:$P") &
if xcode-select -p >/dev/null 2>&1; then exec python3 -m http.server $P --bind 127.0.0.1
else exec ruby -run -e httpd . -p $P --bind-address=127.0.0.1; fi
