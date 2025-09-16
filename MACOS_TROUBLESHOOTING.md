# 🍎 Устранение проблем на macOS

## Частые проблемы и решения

### 1. `python: command not found`
**Проблема:** На macOS команда `python` может отсутствовать или указывать на Python 2.

**Решение:** Используйте `python3` вместо `python`:
```bash
# Вместо python используйте python3
python3 --version
python3 -m pip install --upgrade pip
```

### 2. Ошибки сборки Frontend на ARM-процессорах (M1/M2/M3)
**Проблема:** `Cannot find module @rollup/rollup-darwin-arm64`

**Решение:** Выполните чистую установку:
```bash
cd frontend/tbcparcer-frontend
rm -rf node_modules package-lock.json
npm install
```

### 3. Проблемы с pip на macOS
**Проблема:** `pip: command not found`

**Решение:** Используйте `pip3`:
```bash
pip3 install -r requirements.txt
```

### 4. Права доступа к скрипту start.sh
**Проблема:** `Permission denied: ./start.sh`

**Решение:** Сделайте скрипт исполняемым:
```bash
chmod +x start.sh
```

### 5. Порты заняты
**Проблема:** `Address already in use`

**Решение:** Освободите порты:
```bash
# Найти процессы на портах 5000 и 5173
lsof -i :5000
lsof -i :5173

# Завершить процессы (замените PID на реальный)
kill -9 PID
```

### 7. Ошибка `externally-managed-environment`
**Проблема:** `error: externally-managed-environment`

**Причина:** macOS защищает системный Python от изменений.

**Решение:** Скрипт уже исправлен для использования виртуального окружения:
```bash
# Автоматически используется в start.sh
venv/bin/python3 -m pip install -r requirements.txt
```

**Ручное решение:**
```bash
cd backend/tbcparcer_api
source venv/bin/activate
venv/bin/python3 -m pip install -r requirements.txt
```
### 6. Проблемы с Homebrew
Если у вас не установлен Python 3 или Node.js:

```bash
# Установка Homebrew (если не установлен)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Установка Python 3
brew install python@3.11

# Установка Node.js
brew install node@22
```

## Быстрая диагностика

Выполните эти команды для проверки системы:

```bash
# Проверка версий
python3 --version    # Должно быть 3.11+
node --version       # Должно быть 22+
npm --version        # Должно быть 10+

# Проверка портов
lsof -i :5000        # Backend
lsof -i :5173        # Frontend

# Проверка процессов
ps aux | grep python
ps aux | grep node
```

## Альтернативный запуск

Если автоматический скрипт не работает, запустите компоненты по отдельности:

### Терминал 1: Backend
```bash
cd backend/tbcparcer_api
python3 -m venv venv
source venv/bin/activate
pip3 install -r requirements.txt
python3 src/main.py
```

### Терминал 2: Frontend
```bash
cd frontend/tbcparcer-frontend
rm -rf node_modules package-lock.json
npm install
npm run dev
```

### Терминал 3: Telegram-бот
```bash
cd telegram_bot
pip3 install -r requirements.txt
python3 bot.py
```

## Поддержка

Если проблемы остаются, проверьте:
1. Версии Python и Node.js
2. Права доступа к файлам
3. Свободные порты 5000 и 5173
4. Логи в консоли каждого компонента

