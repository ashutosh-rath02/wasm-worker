#!/bin/bash

# Simple HTTP server for WASM demo
# Requires Python 3

PORT=8000
WEB_DIR="web"

echo "Starting HTTP server on http://localhost:$PORT"
echo "Open http://localhost:$PORT/demo.html in your browser"
echo "Press Ctrl+C to stop"
echo ""

cd "$WEB_DIR"

# Try Python 3 first, then Python 2
if command -v python3 &> /dev/null; then
    python3 -m http.server $PORT
elif command -v python &> /dev/null; then
    python --version | grep -q "Python 3" && python -m http.server $PORT || {
        echo "Python 3 is required. Please install Python 3."
        exit 1
    }
else
    echo "Python is not installed. Please install Python 3."
    echo "Alternatively, you can use any HTTP server:"
    echo "  - npx http-server web -p 8000"
    echo "  - php -S localhost:8000 -t web"
    exit 1
fi

