#!/bin/bash

# Create data directory for SQLite
mkdir -p data

# Start FastAPI in the background
echo "Starting FastAPI backend..."
python main.py &

# Start the Worker in the background
echo "Starting Background Worker..."
python worker.py &

# Start Streamlit in the foreground
echo "Starting Streamlit frontend..."
# Hugging Face Spaces expects the app to run on port 7860
streamlit run streamlit_app.py --server.port 7860 --server.address 0.0.0.0 --server.headless true
