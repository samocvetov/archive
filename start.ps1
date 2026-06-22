# start.ps1 - Запуск всех компонентов Video Archive

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  🚀 Запуск Video Archive" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Проверка наличия Python
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✓ Python найден: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Python не найден! Установите Python 3.11+" -ForegroundColor Red
    exit 1
}

# Проверка наличия Node.js
try {
    $nodeVersion = node --version 2>&1
    Write-Host "✓ Node.js найден: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js не найден! Установите Node.js 18+" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Запуск компонентов..." -ForegroundColor Yellow
Write-Host ""

# Запуск Backend
Write-Host "[1/3] Запуск Backend (FastAPI) на порту 8000..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", @"
cd '$PSScriptRoot\backend'
Write-Host '🔧 Активация виртуального окружения...' -ForegroundColor Yellow
if (Test-Path '.\venv\Scripts\Activate.ps1') {
    .\venv\Scripts\Activate.ps1
} else {
    Write-Host '⚠️ Виртуальное окружение не найдено. Создайте его:' -ForegroundColor Yellow
    Write-Host '   python -m venv venv' -ForegroundColor White
}
Write-Host '🚀 Запуск FastAPI сервера...' -ForegroundColor Green
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
"@

# Ждём пока backend запустится
Start-Sleep -Seconds 5

# Запуск Frontend
Write-Host "[2/3] Запуск Frontend (React+Vite) на порту 5173..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", @"
cd '$PSScriptRoot\frontend'
Write-Host '🚀 Запуск Vite dev server...' -ForegroundColor Green
npm run dev
"@

# Ждём пока frontend запустится
Start-Sleep -Seconds 5

# Запуск Electron
Write-Host "[3/3] Запуск Electron приложения..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", @"
cd '$PSScriptRoot\electron-app'
Write-Host '🚀 Запуск Electron...' -ForegroundColor Green
npm start
"@

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ✅ Все компоненты запущены!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Полезные ссылки:" -ForegroundColor Cyan
Write-Host "  • Backend API:  http://localhost:8000/docs" -ForegroundColor White
Write-Host "  • Frontend:     http://localhost:5173" -ForegroundColor White
Write-Host "  • Electron:     Отдельное окно" -ForegroundColor White
Write-Host ""
Write-Host "Для остановки нажмите Ctrl+C в каждом окне" -ForegroundColor Yellow
Write-Host ""
