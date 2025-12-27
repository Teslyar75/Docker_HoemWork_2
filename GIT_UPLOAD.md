# Инструкция по загрузке проекта в GitHub

Выполните следующие команды в терминале из папки `HomeWork_2`:

```bash
# Перейти в папку проекта
cd D:\Docker\DockerHomeWork\HomeWork_2

# Инициализировать git репозиторий
git init

# Добавить remote репозиторий
git remote add origin https://github.com/Teslyar75/Docker_HoemWork_2.git

# Добавить все файлы
git add .

# Сделать первый коммит
git commit -m "Initial commit: Flask app with Docker"

# Переименовать ветку в main (если нужно)
git branch -M main

# Загрузить в GitHub
git push -u origin main
```

Если возникнут проблемы с аутентификацией, используйте Personal Access Token вместо пароля.

