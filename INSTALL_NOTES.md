# 🔧 Заметки по установке для разработчиков

## Проблемы с pip на macOS и их решения

### 1. Ошибка `externally-managed-environment`

**Проблема:** 
```
error: externally-managed-environment
This environment is externally managed
```

**Причина:** macOS защищает системный Python от изменений через pip.

**Решение в скрипте:**
```bash
# Вместо обычного pip3
pip3 install -r requirements.txt

# Используем прямой вызов из виртуального окружения
venv/bin/python3 -m pip install -r requirements.txt

# Или для пользовательской установки (Telegram-бот)
python3 -m pip install --user -r requirements.txt
```

### 2. Различия в командах Python

**macOS/Linux:**
- `python3` - Python 3.x
- `pip3` - pip для Python 3.x

**Windows:**
- `python` - может быть Python 2 или 3
- `pip` - соответствующий pip

**Универсальное решение:**
```bash
python3 -m pip install package_name
```

### 3. Виртуальные окружения

**Создание:**
```bash
python3 -m venv venv
```

**Активация:**
```bash
# Linux/macOS
source venv/bin/activate

# Windows
venv\Scripts\activate
```

**Прямое использование без активации:**
```bash
venv/bin/python3 -m pip install package_name
venv/bin/python3 script.py
```

### 4. Проверка окружения

**Проверить, какой Python используется:**
```bash
which python3
python3 --version
```

**Проверить, какой pip используется:**
```bash
which pip3
pip3 --version
```

**Проверить установленные пакеты:**
```bash
pip3 list
# или в виртуальном окружении
venv/bin/python3 -m pip list
```

### 5. Отладка проблем

**Если Backend не запускается:**
```bash
cd backend/tbcparcer_api
source venv/bin/activate
python3 src/main.py
# Смотрим ошибки в консоли
```

**Если Frontend не запускается:**
```bash
cd frontend/tbcparcer-frontend
rm -rf node_modules package-lock.json
npm install
npm run dev
```

**Если Telegram-бот не запускается:**
```bash
cd telegram_bot
python3 -c "import telegram; print('OK')"
# Проверяем, установлен ли python-telegram-bot
```

### 6. Альтернативные способы установки

**Через Homebrew (macOS):**
```bash
brew install python@3.11
brew install node@22
```

**Через pyenv (управление версиями Python):**
```bash
curl https://pyenv.run | bash
pyenv install 3.11.0
pyenv global 3.11.0
```

### 7. Права доступа

**Сделать скрипт исполняемым:**
```bash
chmod +x start.sh
```

**Проверить права:**
```bash
ls -la start.sh
```

### 8. Порты и процессы

**Проверить занятые порты:**
```bash
lsof -i :5000  # Backend
lsof -i :5173  # Frontend
```

**Завершить процессы:**
```bash
kill -9 PID
```

**Найти процессы Python:**
```bash
ps aux | grep python
```

## Рекомендации

1. **Всегда используйте виртуальные окружения** для Python проектов
2. **Используйте прямые пути** к исполняемым файлам в скриптах
3. **Проверяйте версии** Python и Node.js перед установкой
4. **Читайте логи ошибок** - они содержат полезную информацию
5. **Тестируйте на чистой системе** перед передачей заказчику

