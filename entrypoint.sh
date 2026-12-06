#!/bin/bash
set -e

echo "========================================================"
echo "    CyberRisk AI Platform - Docker Container Starting"
echo "========================================================"

# Ensure data directory exists for SQLite database storage
mkdir -p /app/data

# 1. Run database initialization and migrations
echo "[1/3] Verifying SQLite database schema and applying migrations..."
python -m database.init_db

# 2. Start FastAPI Backend in background
echo "[2/3] Starting FastAPI Backend on http://${BACKEND_HOST:-0.0.0.0}:${BACKEND_PORT:-8000}..."
python scripts/run_backend.py &
BACKEND_PID=$!

# 3. Start Streamlit Frontend
echo "[3/3] Starting Streamlit Frontend on http://0.0.0.0:8501..."
streamlit run app.py \
    --server.port=8501 \
    --server.address=0.0.0.0 \
    --server.headless=true \
    --browser.gatherUsageStats=false &
FRONTEND_PID=$!

echo "========================================================"
echo "    CyberRisk AI Platform is Ready!"
echo "    - Web Dashboard: http://localhost:8501"
echo "    - REST API:      http://localhost:8000"
echo "    - API Docs:      http://localhost:8000/docs"
echo "========================================================"

# Graceful shutdown handler
cleanup() {
    echo "Shutting down CyberRisk AI services..."
    kill -TERM "$BACKEND_PID" "$FRONTEND_PID" 2>/dev/null || true
    wait "$BACKEND_PID" "$FRONTEND_PID" 2>/dev/null || true
    echo "Services stopped cleanly."
    exit 0
}

trap cleanup SIGINT SIGTERM

# Wait for either process to terminate; if one stops, shut down remaining cleanly
wait -n "$BACKEND_PID" "$FRONTEND_PID"
EXIT_CODE=$?
echo "A service process stopped with code $EXIT_CODE."
cleanup
