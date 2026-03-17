# IgorHazard workspace

## Перенос проектов в этот репозиторий

Я добавил скрипт `scripts/transfer_projects.sh`, чтобы переносить проекты в директорию `projects/`.

### Быстрый старт

```bash
# копировать проекты (без удаления источника)
scripts/transfer_projects.sh --copy /path/to/ProjectA /path/to/ProjectB

# переместить проекты (источник будет удалён из исходного пути)
scripts/transfer_projects.sh --move /path/to/ProjectA
```

После выполнения:
- проекты появляются в `./projects/<имя_папки>`;
- история операций сохраняется в `projects_transfer.log`.

### Важно

- Если целевая папка уже существует, проект будет пропущен с ошибкой.
- Можно передавать сразу несколько путей.
