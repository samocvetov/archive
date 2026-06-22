# 🚀 Инструкция по сборке проекта на Windows 11

## ✅ Исправления в коде (уже выполнены)

Все критические проблемы исправлены:
- ✅ Добавлен `import asyncio` в `backend/routers/videos.py`
- ✅ Добавлен `and_` в импорты `backend/routers/fragments.py`
- ✅ Заменён опасный `eval()` на безопасный `float(Fraction(...))`
- ✅ Добавлено логирование ошибок вместо молчаливого игнорирования
- ✅ SECRET_KEY теперь генерируется автоматически
- ✅ CORS ограничен localhost и переменной окружения

---

## 📋 Требования для Windows 11

### Обязательные компоненты:
1. **Python 3.11+** - [Скачать](https://www.python.org/downloads/)
2. **Node.js 18+** - [Скачать](https://nodejs.org/)
3. **Git** - [Скачать](https://git-scm.com/download/win)
4. **FFmpeg** - [Скачать](https://ffmpeg.org/download.html) или через choco: `choco install ffmpeg`

### Опционально (для сборки Electron):
- **Visual Studio Build Tools** - для нативных модулей

---

## 🔧 Установка и запуск (Development режим)

### Шаг 1: Клонирование проекта
```powershell
cd C:\Projects
git clone <your-repo-url> video-archive
cd video-archive
```

### Шаг 2: Установка Backend зависимостей
```powershell
cd backend
python -m venv venv
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

### Шаг 3: Установка Frontend зависимостей
```powershell
cd ..\frontend
npm install
```

### Шаг 4: Установка Electron зависимостей
```powershell
cd ..\electron-app
npm install
```

---

## ▶️ Запуск приложения

### Вариант A: По отдельности (3 терминала)

**Терминал 1 - Backend:**
```powershell
cd backend
.\venv\Scripts\Activate.ps1
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

**Терминал 2 - Frontend:**
```powershell
cd frontend
npm run dev
```

**Терминал 3 - Electron:**
```powershell
cd electron-app
npm start
```

### Вариант B: Одним скриптом (PowerShell)

Создайте файл `start.ps1`:
```powershell
# start.ps1
$ErrorActionPreference = "Stop"

Write-Host "🚀 Запуск Video Archive..." -ForegroundColor Green

# Запуск Backend
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\backend'; .\venv\Scripts\Activate.ps1; python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000"

# Ждём пока backend запустится
Start-Sleep -Seconds 3

# Запуск Frontend
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\frontend'; npm run dev"

# Ждём пока frontend запустится
Start-Sleep -Seconds 5

# Запуск Electron
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\electron-app'; npm start"

Write-Host "✅ Все компоненты запущены!" -ForegroundColor Green
```

Запуск:
```powershell
.\start.ps1
```

---

## 📦 Сборка Electron приложения для Windows

### Создание установочного файла (.exe)

```powershell
cd electron-app
npm run build
```

После сборки в папке `electron-app/dist` появятся:
- `Video Archive Setup x.x.x.exe` - установщик (NSIS)
- `win-unpacked/` - портативная версия

### Настройки сборки (electron-app/package.json)

```json
{
  "build": {
    "appId": "com.videoarchive.app",
    "productName": "Video Archive",
    "directories": {
      "output": "dist"
    },
    "files": [
      "main.js",
      "preload.js",
      "package.json"
    ],
    "win": {
      "target": ["nsis", "portable"],
      "icon": "icon.ico"
    },
    "nsis": {
      "oneClick": false,
      "allowToChangeInstallationDirectory": true,
      "createDesktopShortcut": true,
      "createStartMenuShortcut": true
    }
  }
}
```

---

## 🐳 Запуск через Docker (Альтернатива)

Если установлен Docker Desktop:

```powershell
# Сборка и запуск всех сервисов
docker-compose up --build

# Или в фоновом режиме
docker-compose up -d
```

Приложение будет доступно по адресу: http://localhost:3000

---

## 🔍 Проверка работы

1. **Backend API**: Откройте http://localhost:8000/docs
   - Должна открыться Swagger документация
   - Проверьте endpoint `/api/health`

2. **Frontend**: Откройте http://localhost:5173
   - Должна загрузиться страница входа

3. **Electron**: После запуска `npm start`
   - Должно открыться десктопное окно
   - Проверьте меню "Файл" → "Выбрать папку"

---

## ⚠️ Возможные проблемы и решения

### Ошибка: "ModuleNotFoundError: No module named 'asyncio'"
**Решение:** Убедитесь, что Python 3.7+
```powershell
python --version
```

### Ошибка: "npm ERR! code ENOSPC"
**Решение:** Очистите кэш npm
```powershell
npm cache clean --force
```

### Ошибка: "FFmpeg not found"
**Решение:** Установите FFmpeg и добавьте в PATH
```powershell
choco install ffmpeg
# или скачайте с https://ffmpeg.org/download.html
```

### Ошибка: "CORS policy" при запуске Electron
**Решение:** Убедитесь, что backend запущен на порту 8000
```powershell
netstat -ano | findstr :8000
```

### Electron не запускается
**Решение:** Переустановите зависимости
```powershell
cd electron-app
rm -rf node_modules package-lock.json
npm install
```

---

## 📊 Структура проекта

```
video-archive/
├── backend/                 # FastAPI сервер
│   ├── main.py             # Точка входа
│   ├── config.py           # Конфигурация
│   ├── routers/            # API endpoints
│   ├── services/           # Бизнес-логика
│   └── requirements.txt    # Python зависимости
├── frontend/               # React приложение
│   ├── src/
│   ├── public/
│   └── package.json       # Node зависимости
├── electron-app/          # Electron оболочка
│   ├── main.js           # Главный процесс
│   ├── preload.js        # Мост безопасности
│   └── package.json      # Конфиг сборки
├── docker-compose.yml     # Docker конфигурация
└── README.md             # Документация
```

---

## 🎯 Быстрые команды

| Команда | Описание |
|---------|----------|
| `cd backend && .\venv\Scripts\Activate.ps1 && python -m uvicorn main:app --reload` | Запуск backend |
| `cd frontend && npm run dev` | Запуск frontend (dev) |
| `cd electron-app && npm start` | Запуск Electron (dev) |
| `cd electron-app && npm run build` | Сборка Electron для Windows |
| `docker-compose up --build` | Запуск всего в Docker |

---

## 📞 Поддержка

При возникновении проблем:
1. Проверьте логи в консоли каждого терминала
2. Убедитесь, что все зависимости установлены
3. Проверьте, что порты 8000, 5173 не заняты
4. Перезапустите приложение после изменений

**Удачи! 🎉**
