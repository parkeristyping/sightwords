#!/bin/bash
cd "$(dirname "$0")"
PORT=8234
# Kill any existing server on this port
lsof -ti:$PORT | xargs kill 2>/dev/null
# Start server in background
python3 -m http.server $PORT &>/dev/null &
SERVER_PID=$!
# Open browser
sleep 0.3
open "http://localhost:$PORT/index.html"
# Wait for user to close terminal, then kill server
trap "kill $SERVER_PID 2>/dev/null" EXIT
echo "Sight Words running at http://localhost:$PORT"
echo "Close this window to stop the server."
cat
