#!/bin/bash
# 启动本地 HTTP 服务器，避免 file:// CORS 问题
PORT=8080
echo "🦙 Ollama Chat 启动中..."
echo "➜  访问地址: http://localhost:$PORT"
echo "   按 Ctrl+C 停止服务器"
echo ""
open "http://localhost:$PORT"
python3 -m http.server $PORT
