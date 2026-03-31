#!/bin/bash

set -e

MEMORY_DIR="$HOME/ai-memory-backend"
AGENT_DIR="$HOME/ai-agent-core"
VOICE_DIR="$HOME/realtime-voice-ai"

MEMORY_PORT=8000
AGENT_PORT=8001
VOICE_PORT=3000

require_dir() {
  if [ ! -d "$1" ]; then
    echo "Missing directory: $1"
    exit 1
  fi
}

cleanup_pid_file() {
  local dir="$1"
  local pid_file="$2"
  local name="$3"

  if [ -f "$dir/$pid_file" ]; then
    local pid
    pid=$(cat "$dir/$pid_file")

    if kill -0 "$pid" 2>/dev/null; then
      echo "Stopping existing $name process (PID $pid)..."
      kill "$pid" 2>/dev/null || true
      sleep 1
      if kill -0 "$pid" 2>/dev/null; then
        echo "Force killing $name process (PID $pid)..."
        kill -9 "$pid" 2>/dev/null || true
      fi
    fi

    rm -f "$dir/$pid_file"
  fi
}

cleanup_port() {
  local port="$1"
  local name="$2"
  local pids

  pids=$(lsof -ti :"$port" 2>/dev/null || true)

  if [ -n "$pids" ]; then
    echo "Port $port is already in use. Cleaning up existing $name process(es)..."
    for pid in $pids; do
      kill "$pid" 2>/dev/null || true
    done
    sleep 1

    pids=$(lsof -ti :"$port" 2>/dev/null || true)
    if [ -n "$pids" ]; then
      for pid in $pids; do
        echo "Force killing PID $pid on port $port..."
        kill -9 "$pid" 2>/dev/null || true
      done
    fi
  fi
}

start_python_service() {
  local dir="$1"
  local module="$2"
  local port="$3"
  local name="$4"

  cleanup_pid_file "$dir" ".${name}.pid" "$name"
  cleanup_port "$port" "$name"

  echo "Starting $name on port $port..."
  (
    cd "$dir"
    source venv/bin/activate
    nohup python -m uvicorn "$module" --reload --port "$port" > ".${name}.log" 2>&1 &
    echo $! > ".${name}.pid"
  )
}

start_node_service() {
  local dir="$1"
  local port="$2"
  local name="$3"

  cleanup_pid_file "$dir" ".${name}.pid" "$name"
  cleanup_port "$port" "$name"

  echo "Starting $name on port $port..."
  (
    cd "$dir"
    nohup npm start > ".${name}.log" 2>&1 &
    echo $! > ".${name}.pid"
  )
}

require_dir "$MEMORY_DIR"
require_dir "$AGENT_DIR"
require_dir "$VOICE_DIR"

start_python_service "$MEMORY_DIR" "server:app" "$MEMORY_PORT" "memory-backend"
start_python_service "$AGENT_DIR" "agent:app" "$AGENT_PORT" "agent-core"
start_node_service "$VOICE_DIR" "$VOICE_PORT" "realtime-voice-ai"

echo ""
echo "All services started:"
echo "- Memory backend: http://127.0.0.1:$MEMORY_PORT"
echo "- Agent core:     http://127.0.0.1:$AGENT_PORT"
echo "- Voice UI:       http://127.0.0.1:$VOICE_PORT"
echo ""
echo "Logs are written inside each repo as hidden .log files."
echo "PID files are also written inside each repo as hidden .pid files."