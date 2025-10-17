# 🧠 RAG System - AI-Powered Web Knowledge Base

A production-grade **Retrieval-Augmented Generation (RAG)** system that asynchronously ingests web content and enables users to query the knowledge base for grounded, fact-based answers powered by AI.

## 📖 What is This Project?

This is an intelligent knowledge base system that:

1. **Scrapes and processes** content from any web URL
2. **Stores information** in a semantic vector database
3. **Understands your questions** using AI embeddings
4. **Retrieves relevant information** through similarity search
5. **Generates accurate answers** using Groq's LLM, grounded in the actual content

Think of it as your personal AI assistant that learns from web content you feed it, and then answers your questions based on what it has learned - with citations!

## ✨ Key Features

- 🚀 **Asynchronous URL Ingestion** - Background processing of web content
- 📊 **Message Queue System** - Redis-based job queuing for scalability
- 🔍 **Vector Semantic Search** - Qdrant for intelligent similarity search
- 🤖 **AI-Powered Answers** - Groq LLM generates grounded, factual responses
- 💾 **Status Tracking** - SQLite database tracks ingestion progress
- 🎨 **Web Interface** - Beautiful Streamlit frontend
- 🔌 **RESTful APIs** - FastAPI backend for integration

## 🏗️ Architecture

```
┌──────────────┐      ┌──────────────┐      ┌─────────────┐
│  Streamlit   │─────▶│   FastAPI    │─────▶│   Redis     │
│   Frontend   │      │   Backend    │      │   Queue     │
└──────────────┘      └──────────────┘      └─────────────┘
                             │                      │
                             │                      ▼
                             │              ┌─────────────┐
                             │              │   Worker    │
                             │              │  Process    │
                             │              └─────────────┘
                             │                      │
                             ▼                      ▼
                      ┌──────────────┐      ┌─────────────┐
                      │   Qdrant     │◀─────│  Sentence   │
                      │  VectorDB    │      │ Transformers│
                      └──────────────┘      └─────────────┘
                             │
                             ▼
                      ┌──────────────┐
                      │   Groq AI    │
                      │  (LLM API)   │
                      └──────────────┘
```

## 📋 Prerequisites

Before you begin, ensure you have:

- **Python 3.11+** installed
- **Docker** installed (for Redis and Qdrant)
- **Groq API Key** ([Get one free here](https://console.groq.com))
- Basic terminal/command line knowledge

## 🚀 Complete Setup Guide (Step-by-Step)

### Step 1: Clone/Download the Project

```bash
# If using git
git clone <repository-url>
cd <project-directory>

# Or simply download and extract the project files
```

### Step 2: Install Python Dependencies

```bash
# Install all required packages
pip install -r requirements.txt
```

**What gets installed:**
- FastAPI & Uvicorn (API server)
- Redis client (message queue)
- Qdrant client (vector database)
- Sentence-transformers (embeddings)
- Groq SDK (AI responses)
- BeautifulSoup4 (web scraping)
- Streamlit (web interface)
- And supporting libraries

### Step 3: Configure Environment Variables


**Required configuration in `.env`:**
```env
# Get your free API key from: https://console.groq.com
GROQ_API_KEY=your_actual_groq_api_key_here

# Local services (defaults are fine for local dev)
REDIS_HOST=localhost
REDIS_PORT=6379
QDRANT_HOST=localhost
QDRANT_PORT=6333
```

### Step 4: Start Redis (Message Queue)

Redis manages the asynchronous job queue.

```bash
# Using Docker (recommended)
docker run -d --name rag-redis -p 6379:6379 redis:latest

# Verify it's running
docker ps | grep rag-redis
```

**Alternative installations:**
- **macOS:** `brew install redis && brew services start redis`
- **Ubuntu:** `sudo apt-get install redis-server && sudo service redis-server start`
- **Windows:** Use Docker or WSL2

### Step 5: Start Qdrant (Vector Database)

Qdrant stores embeddings and enables semantic search.

```bash
# Using Docker (recommended)
docker run -d --name rag-qdrant -p 6333:6333 qdrant/qdrant:latest

# Verify it's running
curl http://localhost:6333/
```

**Alternative:** Download Qdrant binary from [qdrant.tech](https://qdrant.tech/documentation/guides/installation/)

### Step 6: Start the FastAPI Backend

This is the core API server.

```bash
# Terminal 1: Start FastAPI

```

You should see:
```
INFO:     Uvicorn running on http://0.0.0.0:5000
INFO:     Application startup complete.
```

**The API is now available at:** `http://localhost:5000`

### Step 7: Start the Background Worker

The worker processes URLs from the queue.

```bash
# Terminal 2: Start Worker (in a new terminal)
python worker.py
```

You should see:
```
INFO - Worker started. Listening for jobs...
```

### Step 8: Start the Streamlit Frontend

Launch the beautiful web interface.

```bash
# Terminal 3: Start Streamlit (in a new terminal)
streamlit run streamlit_app.py
```

The Streamlit app will automatically open in your browser at: `http://localhost:8501`



## 🎯 How to Use the System

### Using the Streamlit Web Interface

#### 1. **Ingest URLs** (📥 Tab)
- Enter a web URL (e.g., `https://en.wikipedia.org/wiki/Python_(programming_language)`)
- Click "🚀 Ingest URL"
- Copy the **URL ID** for status checking
- The system will:
  - Fetch the webpage
  - Extract and clean text
  - Split into chunks
  - Generate embeddings
  - Store in vector database

#### 2. **Query Knowledge Base** (🔍 Tab)
- Wait for URLs to finish processing (check status first)
- Enter your question (e.g., "What are the main features of Python?")
- Adjust number of sources (1-10)
- Click "🔍 Search & Answer"
- Get AI-generated answer with sources!

#### 3. **Check Status** (📊 Tab)
- View system health
- Check Redis queue length
- Monitor URL processing status using URL ID


## 📁 Project Structure

```
rag-system/
├── streamlit_app.py        # Streamlit web interface
├── main.py                 # FastAPI server entry point
├── worker.py              # Background worker entry point
├── requirements.txt       # Python dependencies
├── .env.example          # Environment variables template
├── .env                  # Your configuration (create this)
│
├── src/                  # Core application code
│   ├── app.py           # FastAPI application & endpoints
│   ├── worker.py        # Worker processing logic
│   ├── config.py        # Configuration management
│   ├── database.py      # SQLite operations
│   ├── embeddings.py    # Sentence-transformers embeddings
│   ├── queue_manager.py # Redis queue management
│   ├── text_processor.py # Web scraping & text chunking
│   └── vector_store.py  # Qdrant vector operations
│
├── data/                # SQLite database (auto-created)
└── README.md           # This file
```

## 🔧 Configuration Options

Edit `.env` to customize:

| Variable | Description | Default |
|----------|-------------|---------|
| `GROQ_API_KEY` | Groq API key (required) | - |
| `REDIS_HOST` | Redis server hostname | `localhost` |
| `REDIS_PORT` | Redis server port | `6379` |
| `QDRANT_HOST` | Qdrant server hostname | `localhost` |
| `QDRANT_PORT` | Qdrant server port | `6333` |
| `CHUNK_SIZE` | Words per text chunk | `500` |
| `CHUNK_OVERLAP` | Word overlap between chunks | `50` |
| `TOP_K_RESULTS` | Default search results count | `5` |
| `EMBEDDING_MODEL` | Sentence-transformers model | `all-MiniLM-L6-v2` |

## 🔄 Complete Workflow Explained

1. **User submits URL** via Streamlit or API
2. **FastAPI validates** and creates DB record (status: `pending`)
3. **URL pushed to Redis queue** (async processing)
4. **Worker picks up job** from queue
5. **Worker fetches webpage** using requests + BeautifulSoup
6. **Text is cleaned** (removes HTML, scripts, nav, etc.)
7. **Text is chunked** with overlap for context
8. **Embeddings generated** using sentence-transformers
9. **Stored in Qdrant** with metadata
10. **Status updated** to `completed`
11. **User queries** via Streamlit or API
12. **Query is embedded** using same model
13. **Qdrant searches** for similar chunks (cosine similarity)
14. **Top-K chunks retrieved** with relevance scores
15. **Context sent to Groq** with user question
16. **Groq generates answer** grounded in context
17. **Response returned** with sources and citations

