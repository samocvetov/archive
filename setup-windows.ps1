# setup-windows.ps1
# Скрипт автоматической настройки проекта Video Archive на Windows 11

Write-Host "🚀 Начало установки Video Archive на Windows..." -ForegroundColor Green

# Проверка наличия Python
if (!(Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Ошибка: Python не найден. Установите Python с https://python.org" -ForegroundColor Red
    exit 1
}

# Проверка наличия Node.js
if (!(Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Ошибка: Node.js не найден. Установите Node.js с https://nodejs.org" -ForegroundColor Red
    exit 1
}

# 1. Настройка Backend
Write-Host "`n📦 Установка зависимостей Backend..." -ForegroundColor Cyan
Set-Location backend
python -m venv venv
.\venv\Scripts\Activate.ps1
pip install --upgrade pip
pip install -r requirements.txt
Set-Location ..

# 2. Настройка Frontend
Write-Host "`n🎨 Установка зависимостей Frontend..." -ForegroundColor Cyan
Set-Location frontend
npm install
npm run build
Set-Location ..

# 3. Настройка Electron
Write-Host "`n🖥️ Установка зависимостей Electron..." -ForegroundColor Cyan
Set-Location electron-app
npm install
Set-Location ..

# 4. Создание файла окружения
if (!(Test-Path "backend\.env")) {
    Write-Host "`n⚙️ Создание файла .env..." -ForegroundColor Yellow
    @"
SECRET_KEY=$(python -c "import secrets; print(secrets.token_urlsafe(32))")
DATABASE_URL=sqlite:///./video_archive.db
ALLOWED_ORIGINS=["http://localhost:5173", "http://localhost:3000"]
DEBUG=True
"@ | Out-File -FilePath "backend\.env" -Encoding utf8
}

Write-Host "`n✅ Установка завершена!" -ForegroundColor Green
Write-Host "`n📋 Как запустить:" -ForegroundColor Yellow
Write-Host "   Вариант А (Разработка): Запустите три терминала:"
Write-Host "     1. cd backend; .\venv\Scripts\Activate.ps1; uvicorn main:app --reload"
Write-Host "     2. cd frontend; npm run dev"
Write-Host "     3. cd electron-app; npm start"
Write-Host ""
Write-Host "   Вариант Б (Готовое приложение):"
Write-Host "     cd electron-app; npm run build:win"
Write-Host "     Затем запустите .exe файл из папки dist" -ForegroundColor Green
