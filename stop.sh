

#!/bin/bash

echo "Stopping all services..."

# Stop memory backend
if [ -f "../ai-memory-backend/.memory-backend.pid" ]; then
  PID=$(cat ../ai-memory-backend/.memory-backend.pid)
  kill $PID 2>/dev/null
  rm ../ai-memory-backend/.memory-backend.pid
  echo "Stopped memory-backend"
fi

# Stop agent core
if [ -f "../ai-agent-core/.agent-core.pid" ]; then
  PID=$(cat ../ai-agent-core/.agent-core.pid)
  kill $PID 2>/dev/null
  rm ../ai-agent-core/.agent-core.pid
  echo "Stopped agent-core"
fi

# Stop realtime voice AI
if [ -f "../realtime-voice-ai/.realtime-voice-ai.pid" ]; then
  PID=$(cat ../realtime-voice-ai/.realtime-voice-ai.pid)
  kill $PID 2>/dev/null
  rm ../realtime-voice-ai/.realtime-voice-ai.pid
  echo "Stopped realtime-voice-ai"
fi

echo "All services stopped."