# TBCparcer - Система учета финансовых чеков

Автоматизированная система для парсинга, учета и анализа финансовых чеков из Узбекистана с использованием AI технологий.

## Возможности системы

### 🤖 Telegram-бот
- Автоматический парсинг чеков через AI (OpenAI GPT-4o-mini)
- Проверка на дубликаты транзакций
- Команды управления: `/start`, `/help`, `/operators`, `/db`, `/export`
- Персональные операторы для каждого пользователя
- Резервное копирование данных

### 💻 Веб-интерфейс
- Интерактивная таблица с возможностью редактирования
- Изменение размера колонок мышью
- Drag & Drop для перестановки колонок
- Настройки выравнивания текста (лево, центр, право)
- Цветовое выделение ячеек
- Строгий деловой дизайн без эмодзи

### 📊 Экспорт данных
- Экспорт в Excel (.xlsx) с сохранением форматирования
- Экспорт в CSV и JSON
- Сводные отчеты со статистикой
- Сохранение ширины колонок, выравнивания и цветов

### 🏦 База операторов
- 69 предустановленных операторов из Узбекистана
- Персональные операторы для каждого пользователя
- Автоматическое определение оператора при парсинге

## Архитектура системы

```
TBCparcer/
├── backend/                 # Flask API сервер
│   └── tbcparcer_api/
│       ├── src/
│       │   ├── models/      # Модели данных (SQLAlchemy)
│       │   ├── routes/      # API маршруты
│       │   ├── services/    # Бизнес-логика
│       │   └── main.py      # Точка входа
│       └── requirements.txt
├── frontend/                # React веб-приложение
│   └── tbcparcer-frontend/
│       ├── src/
│       │   ├── components/  # React компоненты
│       │   └── App.jsx      # Главный компонент
│       └── package.json
├── telegram_bot/           # Telegram бот
│   ├── handlers/           # Обработчики команд
│   ├── utils/              # Утилиты (API клиент, парсер)
│   ├── config/             # Конфигурация
│   └── bot.py              # Главный файл бота
├── database/               # SQL схемы и данные
└── docs/                   # Документация
```

## Установка и запуск

### Требования
- Python 3.11+
- Node.js 22+
- OpenAI API ключ

### 1. Backend (Flask API)

```bash
cd backend/tbcparcer_api
python3 -m venv venv
source venv/bin/activate  # Linux/Mac
# или venv\Scripts\activate  # Windows
pip install -r requirements.txt

# Установка переменных окружения
export OPENAI_API_KEY="your_openai_api_key"
export OPENAI_API_BASE="https://api.openai.com/v1"

# Запуск сервера
python3 src/main.py
```

API будет доступен по адресу: `http://localhost:5000`

### 2. Frontend (React)

**Важно для macOS с ARM-процессорами (M1/M2/M3):** Выполните чистую установку для избежания проблем с нативными зависимостями.

```bash
cd frontend/tbcparcer-frontend

# Чистая установка (рекомендуется для macOS ARM)
rm -rf node_modules package-lock.json
npm install

# Запуск
npm run dev
```

Веб-интерфейс будет доступен по адресу: `http://localhost:5173`

### 3. Telegram-бот

```bash
cd telegram_bot
pip install -r requirements.txt

# Настройка .env файла
cp .env.example .env

# Отредактируйте .env файл:
# TELEGRAM_BOT_TOKEN=8482297276:AAGs9vPxf6AvBElAEhquQTXV5469qNI7bHg
# BACKEND_API_URL=http://localhost:5000
# OPENAI_API_KEY=your_openai_api_key_here

# Запуск бота
python3 bot.py
```

## API Endpoints

### Транзакции
- `GET /api/transactions` - Получить транзакции пользователя
- `POST /api/transactions` - Создать новую транзакцию
- `PUT /api/transactions/{id}` - Обновить транзакцию
- `DELETE /api/transactions/{id}` - Удалить транзакцию

### Операторы
- `GET /api/operators` - Получить операторов
- `POST /api/operators` - Создать персонального оператора

### AI Парсинг
- `POST /api/ai/parse` - Парсинг чека через AI
- `POST /api/ai/parse-and-save` - Парсинг и сохранение в БД
- `POST /api/ai/batch-parse` - Пакетная обработка чеков

### Экспорт
- `POST /api/export/excel` - Экспорт в Excel
- `POST /api/export/json` - Экспорт в JSON
- `POST /api/export/csv` - Экспорт в CSV

## Использование Telegram-бота

### Команды
- `/start` - Начать работу с ботом
- `/help` - Справка по использованию
- `/operators` - Управление операторами
- `/db` - Статистика базы данных
- `/export` - Экспорт данных
- `/add_operator Название - Описание` - Добавить персонального оператора

### Парсинг чеков
Просто отправьте текст чека боту, и он автоматически:
1. Распарсит данные через AI
2. Проверит на дубликаты
3. Сохранит в базу данных
4. Отправит подтверждение

## Поддерживаемые форматы чеков

Система поддерживает чеки от всех основных банков и платежных систем Узбекистана:

### Банки
- **Milliy Bank** (NBU)
- **Hamkor Bank**
- **Asakabank**
- **Agrobank**
- **SmartBank**
- **UzumBank**
- **SQB**

### Платежные системы
- **HUMO**
- **UZCARD**
- **PayMe**
- **Click**
- **Paynet**
- **Beepul**
- **Tenge24**
- **Xazna**

## Безопасность и персонализация

### Изоляция данных
- Каждый пользователь имеет отдельную таблицу транзакций
- Данные не смешиваются между аккаунтами
- Все операции выполняются в контексте пользователя

### Операторы
- Глобальные операторы доступны всем пользователям
- Персональные операторы имеют приоритет при парсинге
- Возможность создания собственных операторов

## Развертывание в продакшене

### Backend
```bash
# Установка зависимостей
pip install gunicorn

# Запуск с Gunicorn
gunicorn -w 4 -b 0.0.0.0:5000 src.main:app
```

### Frontend
```bash
# Сборка для продакшена
pnpm run build

# Файлы будут в папке dist/
```

### Переменные окружения
```bash
# Backend
OPENAI_API_KEY=your_openai_api_key
OPENAI_API_BASE=https://api.openai.com/v1
FLASK_ENV=production

# Telegram Bot
TELEGRAM_BOT_TOKEN=your_telegram_bot_token
BACKEND_API_URL=https://your-api-domain.com/api
```

## Техническая поддержка

При возникновении проблем:
1. Проверьте логи приложений
2. Убедитесь в корректности API ключей
3. Проверьте доступность интернета для AI API

## Лицензия

Проект разработан для внутреннего использования.

---

**TBCparcer v3.0** - Система учета финансовых чеков  
Разработано с использованием Flask, React, OpenAI API

