#!/bin/bash

echo "🛑 Остановка всех процессов..."

# Остановка процессов на портах
fuser -k 5000/tcp 2>/dev/null || true
fuser -k 5001/tcp 2>/dev/null || true  
fuser -k 5002/tcp 2>/dev/null || true
fuser -k 5173/tcp 2>/dev/null || true

# Ожидание завершения процессов
sleep 2

echo "🚀 Запуск Backend API..."
cd backend/tbcparcer_api
source venv/bin/activate
python3 src/main.py &
BACKEND_PID=$!

# Ожидание запуска Backend
sleep 3

echo "🎨 Запуск Frontend..."
cd ../../frontend/tbcparcer-frontend
npm run dev &
FRONTEND_PID=$!

echo "✅ Система запущена!"
echo "Backend PID: $BACKEND_PID"
echo "Frontend PID: $FRONTEND_PID"
echo ""
echo "🌐 Откройте http://localhost:5173 в браузере"
echo "🔧 Backend API доступен на http://localhost:5000"
echo ""
echo "Нажмите Ctrl+C для остановки..."

# Ожидание сигнала завершения
trap 'echo "🛑 Остановка системы..."; kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit' INT

wait

