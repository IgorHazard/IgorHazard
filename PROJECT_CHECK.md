# Проверка и перенос проектов

## Текущее состояние
Внутри `/workspace/IgorHazard` сейчас нет исходных проектов, только служебные файлы репозитория.

## Что добавлено
Чтобы можно было "перенести проекты туда", добавлен скрипт:
- `scripts/transfer_projects.sh`

Он переносит (`--move`) или копирует (`--copy`) указанные директории в папку `projects/`.

## Пример
```bash
scripts/transfer_projects.sh --copy /path/to/ProjectA /path/to/ProjectB
```
