


# AI System Starter

A minimal, production-style starter that runs a complete AI system locally with one command.

This project connects three separate services into a working system:

- realtime-voice-ai — real-time voice interface
- ai-agent-core — decision and reasoning layer
- ai-memory-backend — persistent memory system

---

## Overview

This repository acts as the entry point for a modular AI architecture. Instead of a single monolithic app, each component is separated by responsibility and communicates over HTTP.

The goal is to provide a clean, understandable reference for building scalable AI systems.

---

## Architecture

User (Voice or Text)
   ↓
realtime-voice-ai (Interface Layer)
   ↓
ai-agent-core (LLM Decision Layer)
   ↓
ai-memory-backend (Memory Layer)
   ↓
Response → Voice Playback

---

## What This Provides

- One-command startup for a multi-service AI system
- Clean separation of concerns across services
- Real-time voice input and output
- LLM-powered reasoning and routing
- Persistent memory storage and retrieval
- Local development setup with minimal configuration

---

## Requirements

Before running this system, you must have the following repositories cloned locally:

- ai-memory-backend
- ai-agent-core
- realtime-voice-ai

They should exist at:

```
~/ai-memory-backend
~/ai-agent-core
~/realtime-voice-ai
```

Each repo must be set up with:

- its own virtual environment (Python projects)
- dependencies installed
- a valid `.env` file with your API key

---

## Setup

### 1. Make scripts executable

```
chmod +x start.sh
chmod +x stop.sh
```

### 2. Start the system

```
./start.sh
```

This will:

- start memory backend on port 8000
- start agent core on port 8001
- start voice interface on port 3000

---

## Usage

Open your browser:

```
http://localhost:3000
```

Then:

1. Connect
2. Use voice or text
3. Interact with your AI system

Example:

- "My favorite food is sushi"
- "What do I like to eat?"

---

## Stopping the System

```
./stop.sh
```

This will:

- stop all running services
- clean up PID files

---

## How It Works

- The voice layer captures input and streams it in real time
- The agent layer decides what to do using an LLM
- The memory layer stores and retrieves structured data
- The system returns a response and optionally plays it back as audio

Each service runs independently and communicates over HTTP.

---

## Design Principles

- Modular architecture
- Clear separation of concerns
- Replaceable components
- Local-first development
- Minimal setup for new users

---

## Notes

- Runtime files (`.log`, `.pid`) are generated during execution and should not be committed
- Ports 8000, 8001, and 3000 must be available
- Each service must be configured correctly before running this starter

---

## Future Improvements

- Docker-based setup
- Health checks for each service
- Automatic repo cloning
- Unified configuration management

---

## License

MIT