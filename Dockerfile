FROM python:3.12-slim

# Install system dependencies required by PyMuPDF
RUN apt-get update && apt-get install -y --no-install-recommends \
    libglib2.0-0 \
    libgl1 \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy requirements first for better caching
COPY backend/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY backend/ ./backend/
COPY frontend/ ./frontend/

# Expose port (Railway sets PORT env var automatically)
EXPOSE 8000

# Start with uvicorn in production mode
CMD uvicorn backend.main:app --host 0.0.0.0 --port ${PORT:-8000} --workers 2
