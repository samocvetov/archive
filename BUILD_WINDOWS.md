# 🚀 Полная инструкция по сборке для Windows 11

## ✅ Выполненные исправления

Все критические уязвимости и ошибки исправлены:
- ✅ `asyncio` импортирован в `videos.py`
- ✅ `and_` добавлен в импорты `fragments.py`  
- ✅ `eval()` заменён на безопасный `float(Fraction())`
- ✅ Добавлено логирование ошибок
- ✅ SECRET_KEY генерируется автоматически
- ✅ CORS настроен безопасно

---

## 📦 Вариант 1: Быстрый старт (рекомендуется)

### Шаг 1: Установка зависимостей

Откройте PowerShell **от имени администратора** и выполните:

```powershell
# Установите winget пакеты (если нет)
winget install Python.Python.3.11
winget install OpenJS.NodeJS.LTS
winget install Git.Git
winget install Gyan.FFmpeg
```

Или вручную скачайте:
- Python 3.11+: https://python.org/downloads
- Node.js 18+: https://nodejs.org/
- Git: https://git-scm.com/download/win
- FFmpeg: https://ffmpeg.org/download.html

### Шаг 2: Клонирование проекта

```powershell
cd C:\Projects
git clone <URL-вашего-репозитория> video-archive
cd video-archive
```

### Шаг 3: Автоматическая установка

Просто запустите подготовленный скрипт:

```powershell
.\start.ps1
```

Скрипт автоматически:
1. ✅ Проверит наличие Python и Node.js
2. ✅ Создаст виртуальное окружение
3. ✅ Установит все зависимости
4. ✅ Запустит Backend, Frontend и Electron

---

## 🛠️ Вариант 2: Ручная установка

### 3.1: Backend

```powershell
cd backend
python -m venv venv
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

### 3.2: Frontend

```powershell
cd ..\frontend
npm install
```

### 3.3: Electron

```powershell
cd ..\electron-app
npm install
```

---

## ▶️ Запуск приложения

### Режим разработки (3 окна терминала)

**Окно 1 - Backend:**
```powershell
cd backend
.\venv\Scripts\Activate.ps1
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

**Окно 2 - Frontend:**
```powershell
cd frontend
npm run dev
```

**Окно 3 - Electron:**
```powershell
cd electron-app
npm start
```

### Или одним скриптом:

```powershell
.\start.ps1
```

---

## 📦 Сборка .exe установщика для Windows

### Предварительная сборка фронтенда

```powershell
cd frontend
npm run build
```

### Сборка Electron приложения

```powershell
cd ..\electron-app
npm run build:win
```

После сборки в папке `electron-app/dist` появятся:
- 📄 `Video Archive Setup 1.0.0.exe` — полноценный установщик NSIS
- 📄 `Video Archive Setup 1.0.0.exe` (portable) — портативная версия
- 📁 `win-unpacked/` — распакованная версия для отладки

### Настройки установщика

Установщик будет:
- ✅ Создавать ярлык на рабочем столе
- ✅ Добавлять в меню "Пуск"
- ✅ Позволять выбрать директорию установки
- ✅ Требовать права пользователя (не администратора)

---

## 🐳 Альтернатива: Docker

Если установлен Docker Desktop:

```powershell
docker-compose up --build
```

Приложение доступно: http://localhost:3000

---

## 🔍 Проверка работоспособности

### 1. Backend API
Откройте в браузере: http://localhost:8000/docs

Должна открыться Swagger документация со всеми endpoints.

Проверьте health-check:
```
GET http://localhost:8000/api/health
```

### 2. Frontend
Откройте: http://localhost:5173

Должна загрузиться страница авторизации.

### 3. Electron
После запуска `npm start` должно открыться отдельное окно приложения.

Проверьте меню:
- **Файл** → **Выбрать папку** (должен открыться диалог)
- **Справка** → **О программе**

---

## ⚠️ Решение проблем

### Ошибка: "Python не найден"

```powershell
# Проверьте установку
python --version

# Если не работает, добавьте Python в PATH или переустановите
```

### Ошибка: "npm ERR! code ENOSPC"

```powershell
# Очистите кэш npm
npm cache clean --force

# Удалите node_modules
rm -rf node_modules
npm install
```

### Ошибка: "FFmpeg not found"

```powershell
# Установите через winget
winget install Gyan.FFmpeg

# Или добавьте FFmpeg в PATH вручную
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\path\to\ffmpeg\bin", "User")
```

### Ошибка: "CORS policy" в Electron

Убедитесь, что:
1. Backend запущен на порту 8000
2. В `backend/config.py` указан правильный `ALLOWED_ORIGINS`

```powershell
netstat -ano | findstr :8000
```

### Electron не запускается после сборки

1. Установите Visual C++ Redistributable:
   https://aka.ms/vs/17/release/vc_redist.x64.exe

2. Проверьте логи в консоли

3. Попробуйте запустить unpacked версию:
   ```powershell
   cd electron-app/dist/win-unpacked
   .\Video Archive.exe
   ```

### Ошибка сборки: "Cannot find module"

```powershell
cd electron-app
rm -rf node_modules package-lock.json
npm install
npm run build:win
```

---

## 📊 Структура проекта

```
video-archive/
├── backend/                 # FastAPI сервер (Python)
│   ├── main.py             # Точка входа
│   ├── config.py           # Конфигурация (SECRET_KEY, CORS)
│   ├── routers/            # API endpoints
│   │   ├── auth.py        # Авторизация, капча
│   │   ├── videos.py      # Загрузка видео
│   │   └── fragments.py   # Фрагменты
│   ├── services/           # Бизнес-логика
│   │   └── ffmpeg_service.py
│   └── requirements.txt
├── frontend/               # React приложение (TypeScript)
│   ├── src/
│   │   ├── components/    # UI компоненты
│   │   └── App.tsx        # Главный компонент
│   └── package.json
├── electron-app/          # Electron оболочка
│   ├── main.js           # Главный процесс
│   ├── preload.js        # Безопасный мост
│   └── package.json      # Конфиг сборки
├── docker-compose.yml     # Docker конфигурация
├── start.ps1             # Скрипт автозапуска
└── README.md
```

---

## 🎯 Быстрые команды

| Команда | Описание |
|---------|----------|
| `.\start.ps1` | Автозапуск всех компонентов |
| `cd backend && .\venv\Scripts\Activate.ps1 && python -m uvicorn main:app --reload` | Только backend |
| `cd frontend && npm run dev` | Только frontend (dev) |
| `cd electron-app && npm start` | Только Electron (dev) |
| `cd frontend && npm run build` | Сборка frontend |
| `cd electron-app && npm run build:win` | Сборка .exe для Windows |
| `docker-compose up --build` | Запуск в Docker |

---

## 📝 Требования к системе

- **ОС:** Windows 11 (64-bit)
- **RAM:** Минимум 4GB (рекомендуется 8GB)
- **Диск:** 2GB свободного места
- **Python:** 3.11 или новее
- **Node.js:** 18 или новее
- **FFmpeg:** Последняя стабильная версия

---

## 📞 Поддержка

При возникновении проблем:

1. Проверьте логи в каждом терминале
2. Убедитесь, что все зависимости установлены
3. Проверьте, что порты 8000, 5173, 3000 свободны
4. Перезапустите приложение

**Логи для диагностики:**
- Backend: консоль терминала с uvicorn
- Frontend: консоль браузера (F12)
- Electron: DevTools (Ctrl+Shift+I)

---

**🎉 Удачи с проектом!**
