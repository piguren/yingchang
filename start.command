#!/bin/bash
cd "$(dirname "$0")"
echo "正在启动本地服务器..."
echo "在浏览器中打开: http://localhost:8000"
echo "按 Ctrl+C 可停止服务器"
echo ""
open "http://localhost:8000" 2>/dev/null || true
python3 -m http.server 8000
