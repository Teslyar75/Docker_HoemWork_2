# Docker Homework 2

Flask приложение с переменными окружения в Docker контейнере.

## Описание

Простое Flask приложение, которое отображает текущий режим работы из переменной окружения `APP_MODE`.

## Файлы проекта

- `app.py` - Flask приложение
- `requirements.txt` - зависимости Python
- `Dockerfile` - конфигурация Docker образа

## Запуск

### Сборка образа
```bash
docker build -t env-demo .
```

### Запуск контейнера
```bash
docker run -d -p 5000:5000 env-demo
```

### Проверка
Откройте в браузере: http://localhost:5000

Вы должны увидеть: `Current mode: development`

## Переменные окружения

По умолчанию `APP_MODE=development` установлена в Dockerfile.

Для изменения режима при запуске:
```bash
docker run -d -p 5000:5000 -e APP_MODE=production env-demo
```

