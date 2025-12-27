# Скрипт для загрузки проекта в GitHub
# Репозиторий: https://github.com/Teslyar75/Docker_HoemWork_2

Write-Host "Инициализация git репозитория..." -ForegroundColor Green

# Переход в директорию скрипта
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Инициализация git (если еще не инициализирован)
if (-not (Test-Path .git)) {
    git init
    Write-Host "Git репозиторий инициализирован" -ForegroundColor Green
}

# Добавление remote (удаление старого, если существует)
git remote remove origin 2>$null
git remote add origin https://github.com/Teslyar75/Docker_HoemWork_2.git
Write-Host "Remote добавлен" -ForegroundColor Green

# Добавление всех файлов
git add .
Write-Host "Файлы добавлены в staging" -ForegroundColor Green

# Коммит
$commitMessage = "Initial commit: Flask app with Docker"
git commit -m $commitMessage
Write-Host "Коммит создан: $commitMessage" -ForegroundColor Green

# Переименование ветки в main
git branch -M main 2>$null
Write-Host "Ветка переименована в main" -ForegroundColor Green

# Загрузка в GitHub
Write-Host "Загрузка в GitHub..." -ForegroundColor Yellow
Write-Host "ВНИМАНИЕ: Может потребоваться ввод логина и пароля/токена GitHub" -ForegroundColor Red
git push -u origin main

Write-Host "Готово! Проект загружен в GitHub" -ForegroundColor Green
Write-Host "Репозиторий: https://github.com/Teslyar75/Docker_HoemWork_2" -ForegroundColor Cyan

