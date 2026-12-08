# Сборка LineageOS 24.0 для `pdx215` (Docker, Windows хост)

Docker Desktop запущен, Linux engine доступен. Сборка выполняется внутри контейнера на базе Ubuntu 22.04 + OpenJDK 8 (требуется для Android 17 / LineageOS 24). Телефон не меняется скриптами сборки.

## Среда хоста (Windows)
- 32 ГБ ОЗУ → сборка с `-j8` или меньше, рекомендуется swap/ZRAM
- ~590 ГБ свободного места на D: → достаточно для LineageOS (рекомендуется ~400 ГБ)
- Git, git-lfs, python3, adb, fastboot найдены

## Быстрый старт

```powershell
# 1. Перейти в рабочую директорию проекта
cd D:\Android\platform-tools\virstak-os

# 2. Проверить окружение (этап check)
.\docker\run-build.ps1 check

# 3. Синхронизировать исходники LineageOS 24.0 (этап sync)
#    Требуется доступ к GitHub (прокси должен быть пропущен)
.\docker\run-build.ps1 sync

# 4. Подготовить proprietary blobs (этап prepare)
#    Задайте путь к проверенному установочному ZIP LineageOS 24.0 для pdx215
$env:VIRSTAK_SOURCE_ZIP="D:\Android\Sony-XQ-BC72\lineage-24.0-20261201-nightly-pdx215-signed.zip"
.\docker\run-build.ps1 prepare

# 5. Собрать образ (этап build)
.\docker\run-build.ps1 build
```

## Переменные окружения

| Переменная | Значение по умолчанию | Назначение |
| --- | --- | --- |
| `VIRSTAK_LINEAGE_TREE` | `D:\Android\LineageOS\pdx215\lineage` | Путь к рабочему дереву LineageOS (монтируется в контейнер) |
| `VIRSTAK_SOURCE_ZIP` | — | Путь к установочному ZIP LineageOS 24.0 (требуется для `prepare`) |
| `VIRSTAK_BUILD_JOBS` | `8` | Число параллельных задач сборки |

## Этапы сборки

1. **check** — проверка ресурсов, бинарников, версии Java внутри контейнера.
2. **sync** — `repo init` + `repo sync` для `lineage-24.0`. Зафиксировать manifest revision и хеши.
3. **prepare** — `breakfast pdx215`, извлечение proprietary blobs из установочного ZIP через `extract-files.py`. Требуется `VIRSTAK_SOURCE_ZIP` с проверенным хешем.
4. **build** — `brunch pdx215`. Результат: установочный ZIP + `boot.img` + логи + SHA-256.

Только после успешной чистой сборки добавляются изменения VIRSTAK OS (Launcher, темы/SystemUI, Viri, Sony).

## Блокировки безопасности

- Загрузчик уже разблокирован. Не выполнять factory reset, software repair, не переключать слот, не отключать Verified Boot без отдельного явного подтверждения владельца.
- Не удалять резервные копии в `D:\Android\backup\stock-android11`.
- Сборка образа не означает разрешения на установку на телефон.
