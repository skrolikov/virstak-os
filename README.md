# VIRSTAK OS — рабочее дерево

Это подготовка собственной сборки для Sony Xperia 1 III `pdx215`. Телефон не прошивается скриптами этого каталога.

## Состояние

- Целевой базис: LineageOS 24.0 (Android 17), ветка `lineage-24.0`.
- Устройство: Sony XQ-BC72 (`pdx215`), LineageOS 24.0 уже установлен, загрузчик разблокирован.
- Репозиторий проекта: https://github.com/skrolikov/virstak-os.git
- Рабочая директория: `D:\Android\platform-tools\virstak-os/`

## Структура рабочего дерева

| Путь | Назначение |
| --- | --- |
| `docker/Dockerfile` | Образ среды сборки LineageOS 24.0 (Ubuntu 22.04 + OpenJDK 8) |
| `docker/build-lineage.sh` | Этапные команды сборки внутри контейнера (`check`, `sync`, `prepare`, `build`) |
| `docker/run-build.ps1` | Запуск сборки из Windows PowerShell |
| `build/env-check.ps1` | Проверка окружения Windows (без изменений телефона) |
| `config/overlays/virstak-ui/` | Оверлей UI VIRSTAK OS: цвета, темы, размеры, строки |
| `docs/DESIGN.md` | Спецификация дизайна (графит, изумруд ≤10%, 5/10/15/20, светлая/тёмная) |
| `docs/SONY-COMPAT.md` | Матрица совместимости функций Sony |
| `docs/BUILD-WINDOWS.md` | Инструкция по сборке через Docker на Windows |
| `viri/` | Каркас компонента ассистента Viri (AndroidManifest, Kotlin, ресурсы) |
| `analysis/stock-android13/` | Снимок APK с заводской Android 13 (только для анализа) |

## Быстрая проверка окружения (Windows)

```powershell
powershell -ExecutionPolicy Bypass -File build/env-check.ps1
```

## Сборка LineageOS 24.0 (Docker)

```powershell
cd D:\Android\platform-tools\virstak-os
.\docker\run-build.ps1 check       # проверка среды
.\docker\run-build.ps1 sync        # репа инициализация и синхронизация
# $env:VIRSTAK_SOURCE_ZIP="<путь к проверенному ZIP LineageOS 24.0>"
.\docker\run-build.ps1 prepare     # извлечение blobs
.\docker\run-build.ps1 build       # сборка образа
```

Подробнее: [`docs/BUILD-WINDOWS.md`](docs/BUILD-WINDOWS.md).

## Безопасность

См. `platform-tools/AGENTS.md`. Загрузчик уже разблокирован. Не выполнять factory reset, software repair, не переключать слот, не отключать Verified Boot без отдельного явного подтверждения владельца. Не удалять резервные копии в `D:\Android\backup\stock-android11`.

