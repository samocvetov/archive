# АРХИВ - Desktop Application (Electron)

Это Electron-приложение для десктопной версии видеоархива АРХИВ.

## Структура

```
electron-app/
├── main.js          # Главный процесс Electron
├── preload.js       # Preload скрипт для безопасного взаимодействия
├── package.json     # Конфигурация и зависимости
└── README.md        # Этот файл
```

## Установка

### Требования
- Node.js 18+
- Python 3.9+
- FFmpeg

### Шаги установки

1. Установите зависимости Electron:
```bash
cd electron-app
npm install
```

2. Установите зависимости backend:
```bash
cd ../backend
pip install -r requirements.txt
```

3. Установите зависимости frontend:
```bash
cd ../frontend
npm install
```

## Запуск в режиме разработки

### Вариант 1: Все компоненты одновременно
```bash
cd electron-app
npm run dev
```

### Вариант 2: По отдельности

Терминал 1 - Backend:
```bash
cd backend
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

Терминал 2 - Frontend:
```bash
cd frontend
npm run dev
```

Терминал 3 - Electron:
```bash
cd electron-app
npm start
```

## Сборка приложения

### Windows
```bash
npm run build:win
```

### macOS
```bash
npm run build:mac
```

### Linux
```bash
npm run build:linux
```

### Все платформы
```bash
npm run build
```

Собранные приложения появятся в папке `dist/`.

## Интеграция с фронтендом

Для работы с Electron API из React компонента:

```typescript
// Проверка запуска в Electron
if (window.electronAPI?.isElectron) {
  // Выбор директории
  const path = await window.electronAPI.selectDirectory();
  
  // Путь к данным приложения
  const appDataPath = await window.electronAPI.getAppDataPath();
}
```

## Конфигурация API

По умолчанию приложение подключается к:
- Backend: `http://localhost:8000`
- Frontend (dev): `http://localhost:5173`

## Переменные окружения

Создайте файл `.env` в папке `backend/`:

```env
ALLOWED_ORIGINS=http://localhost:5173,http://localhost:3000
SECRET_KEY=your-secret-key-here
DATABASE_URL=sqlite+aiosqlite:///./archive.db
```

## Особенности

- **Автономная работа**: Бэкенд и фронтенд работают внутри приложения
- **Доступ к файловой системе**: Через диалоги выбора файлов/папок
- **Нативное меню**: С поддержкой горячих клавиш
- **Безопасность**: Context Isolation, отключена nodeIntegration

## Troubleshooting

### Ошибка "Cannot find module 'electron'"
```bash
npm install
```

### Backend не запускается
Проверьте что Python и все зависимости установлены:
```bash
cd backend
pip install -r requirements.txt
```

### FFmpeg не найден
Установите FFmpeg:
- Windows: скачайте с https://ffmpeg.org/download.html
- macOS: `brew install ffmpeg`
- Linux: `sudo apt install ffmpeg`
