#!/bin/bash

echo "========================================="
echo "🚀 CUSTOM CRYPTO ADDRESS GENERATOR"
echo "========================================="
echo ""
echo "Starting web server..."
echo ""

# Start the Python Flask server
python3 server.py &
SERVER_PID=$!

echo "✅ Server started with PID: $SERVER_PID"
echo ""
echo "========================================="
echo "📱 Open your browser to:"
echo "   http://localhost:8080"
echo "========================================="
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

# Wait and handle shutdown
trap "echo ''; echo 'Shutting down server...'; kill $SERVER_PID 2>/dev/null; exit" INT TERM

# Keep script running
wait $SERVER_PID