#!/bin/bash
set -e

# TBCparcer - Скрипт быстрого запуска
echo "🚀 Запуск системы TBCparcer..."

# Проверка зависимостей
echo "📋 Проверка зависимостей..."

# Проверка Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 не найден. Установите Python 3.11+"
    exit 1
fi

# Проверка Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js не найден. Установите Node.js 22+"
    exit 1
fi

# Проверка npm
if ! command -v npm &> /dev/null; then
    echo "❌ npm не найден. Установите npm"
    exit 1
fi

echo "✅ Все зависимости найдены"

# Функция для запуска в фоне
run_in_background() {
    local name=$1
    local command=$2
    local dir=$3
    
    echo "🔄 Запуск $name..."
    cd "$dir"
    eval "$command" &
    local pid=$!
    echo "✅ $name запущен (PID: $pid)"
    cd - > /dev/null
}

# Запуск Backend
echo ""
echo "🔧 Запуск Backend API..."

# Активация виртуального окружения
if [ -d "backend/tbcparcer_api/venv" ]; then
    source backend/tbcparcer_api/venv/bin/activate
    echo "✅ Виртуальное окружение активировано"
    echo "📦 Установка/обновление зависимостей Backend..."
    echo "🔄 Обновление pip..."
    backend/tbcparcer_api/venv/bin/python3 -m pip install --upgrade pip
    echo "🔧 Установка пакетов из requirements.txt..."
    backend/tbcparcer_api/venv/bin/python3 -m pip install -r backend/tbcparcer_api/requirements.txt
    echo "✅ Зависимости Backend установлены"
else
    echo "⚠️  Виртуальное окружение не найдено. Создание..."
    cd backend/tbcparcer_api
    python3 -m venv venv
    cd ../..
    source backend/tbcparcer_api/venv/bin/activate
    echo "🔄 Обновление pip..."
    backend/tbcparcer_api/venv/bin/python3 -m pip install --upgrade pip
    echo "🔧 Установка пакетов из requirements.txt..."
    backend/tbcparcer_api/venv/bin/python3 -m pip install -r backend/tbcparcer_api/requirements.txt
    echo "✅ Виртуальное окружение создано и настроено"
fi

# Инициализация БД если нужно
if [ ! -f "backend/tbcparcer_api/src/database/app.db" ]; then
    echo "🗄️  Инициализация базы данных..."
    cd backend/tbcparcer_api
    python3 init_test_data.py
    cd ../..
    echo "✅ База данных инициализирована"
fi

# Запуск Flask
echo "🔄 Запуск Flask сервера..."
cd backend/tbcparcer_api
python3 src/main.py &
BACKEND_PID=$!
cd ../..
sleep 2
if kill -0 $BACKEND_PID 2>/dev/null; then
    echo "✅ Backend API запущен (PID: $BACKEND_PID) - http://localhost:5000"
else
    echo "❌ Ошибка запуска Backend API"
    exit 1
fi

cd ../..

# Запуск Frontend
echo ""
echo "🎨 Запуск Frontend..."
cd frontend/tbcparcer-frontend

# Проверка node_modules и чистая установка для macOS ARM
if [ ! -d "node_modules" ] || [ "$(uname)" = "Darwin" ]; then
    echo "📦 Установка зависимостей Frontend (чистая установка для совместимости)..."
    rm -rf node_modules package-lock.json
    npm install
    echo "✅ Зависимости установлены"
fi

# Запуск React
echo "🔄 Запуск React сервера..."
npm run dev &
FRONTEND_PID=$!
sleep 3
if kill -0 $FRONTEND_PID 2>/dev/null; then
    echo "✅ Frontend запущен (PID: $FRONTEND_PID) - http://localhost:5173"
else
    echo "❌ Ошибка запуска Frontend"
    exit 1
fi

cd ../..

# Запуск Telegram-бота
echo ""
echo "🤖 Запуск Telegram-бота..."

# Проверка зависимостей
if [ ! -f "telegram_bot/.env" ]; then
    echo "⚠️  Файл .env не найден. Скопируйте .env.example в .env и настройте токены"
    cp telegram_bot/.env.example telegram_bot/.env
fi

# Активация виртуального окружения для бота
if [ -d "telegram_bot/venv" ]; then
    source telegram_bot/venv/bin/activate
    echo "✅ Виртуальное окружение для бота активировано"
    echo "📦 Установка/обновление зависимостей Telegram-бота..."
    echo "🔄 Обновление pip..."
    telegram_bot/venv/bin/python3 -m pip install --upgrade pip
    echo "🔧 Установка пакетов из requirements.txt..."
    telegram_bot/venv/bin/python3 -m pip install -r telegram_bot/requirements.txt
    echo "✅ Зависимости Telegram-бота установлены"
else
    echo "⚠️  Виртуальное окружение для бота не найдено. Создание..."
    cd telegram_bot
    python3 -m venv venv
    cd ..
    source telegram_bot/venv/bin/activate
    echo "🔄 Обновление pip..."
    telegram_bot/venv/bin/python3 -m pip install --upgrade pip
    echo "🔧 Установка пакетов из requirements.txt..."
    telegram_bot/venv/bin/python3 -m pip install -r telegram_bot/requirements.txt
    echo "✅ Виртуальное окружение для бота создано и настроено"
fi

# Запуск бота
echo "🔄 Запуск Telegram-бота..."
cd telegram_bot
python3 bot.py &
BOT_PID=$!
cd ..
sleep 2
if kill -0 $BOT_PID 2>/dev/null; then
    echo "✅ Telegram-бот запущен (PID: $BOT_PID)"
else
    echo "❌ Ошибка запуска Telegram-бота"
    exit 1
fi

cd ..

# Информация о запущенных сервисах
echo ""
echo "🎉 Система TBCparcer успешно запущена!"
echo ""
echo "📍 Доступные сервисы:"
echo "   🌐 Веб-интерфейс: http://localhost:5173"
echo "   🔧 Backend API:   http://localhost:5000"
echo "   🤖 Telegram-бот:  Активен"
echo ""
echo "📋 PID процессов:"
echo "   Backend:  $BACKEND_PID"
echo "   Frontend: $FRONTEND_PID"
echo "   Bot:      $BOT_PID"
echo ""
echo "⏹️  Для остановки всех сервисов выполните:"
echo "   kill $BACKEND_PID $FRONTEND_PID $BOT_PID"
echo ""
echo "📖 Подробная документация в README.md"
echo ""
echo "✨ Готово к использованию!"

# Ожидание завершения
wait

