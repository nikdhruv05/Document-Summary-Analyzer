#!/bin/bash

echo "🚀 Starting Document Summary Analyzer..."

# Kill any existing processes
echo "🔄 Stopping existing processes..."
pkill -f nodemon 2>/dev/null || true
pkill -f "react-scripts" 2>/dev/null || true

# Wait a moment
sleep 2

# Start backend
echo "🔧 Starting backend server..."
cd backend
npm run dev &
BACKEND_PID=$!

# Wait for backend to start
sleep 5

# Start frontend
echo "⚛️  Starting frontend server..."
cd ../frontend
npm start &
FRONTEND_PID=$!

# Wait for frontend to start
sleep 10

echo ""
echo "✅ Both servers are running!"
echo "🌐 Frontend: http://localhost:3000"
echo "🔧 Backend: http://localhost:4000"
echo ""
echo "Press Ctrl+C to stop both servers"

# Wait for user to stop
wait
