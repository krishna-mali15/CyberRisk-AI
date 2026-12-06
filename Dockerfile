# ========================================================
# CyberRisk AI - Vulnerability Management Platform
# Production-ready Dockerfile
# ========================================================

# Base image: Official lightweight Python 3.11 slim
FROM python:3.11-slim

# Set environment variables:
# - PYTHONUNBUFFERED=1: Stream logs in real time
# - PYTHONDONTWRITEBYTECODE=1: Prevent writing .pyc files
# - BACKEND_HOST=0.0.0.0: Expose FastAPI to container network
# - BACKEND_PORT=8000: Port for FastAPI backend
# - DATABASE_PATH=/app/data/cyberrisk.db: Database location
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    BACKEND_HOST=0.0.0.0 \
    BACKEND_PORT=8000 \
    DATABASE_PATH=/app/data/cyberrisk.db

# Set container working directory
WORKDIR /app

# Install system dependencies:
# - libgomp1: OpenMP runtime required by XGBoost and scikit-learn
# - curl: Used for container healthchecks
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgomp1 \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and local pre-downloaded wheels for fast build
COPY requirements.txt .
COPY wheels /wheels

# Install Python packages using pre-downloaded wheelhouse (ultra-fast offline installation)
RUN pip install --no-cache-dir --no-index --find-links=/wheels -r requirements.txt && rm -rf /wheels

# Copy entrypoint script and ensure Unix line endings and executable rights
COPY entrypoint.sh .
RUN sed -i 's/\r$//' entrypoint.sh && chmod +x entrypoint.sh

# Copy application source code into container
COPY . .

# Expose Streamlit (8501) and FastAPI (8000)
EXPOSE 8501 8000

# Healthcheck to verify Streamlit frontend is responding
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s --retries=3 \
    CMD curl -f http://localhost:8501/_stcore/health || exit 1

# Execute startup entrypoint
ENTRYPOINT ["./entrypoint.sh"]
