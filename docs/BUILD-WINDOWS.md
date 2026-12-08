# Подготовка среды сборки под Windows (предварительно)

Текущий компьютер: Windows, 32 ГБ ОЗУ, ~18 логических CPU, ~590 ГБ свободного места на D:. Официальное руководство LineageOS 21+ рекомендует ~400 ГБ диска и 64 ГБ ОЗУ. Сборка на 32 ГБ возможна, но потребует swap/ZRAM и меньшей параллельности (`-j8` или меньше).

## Блокеры прямо сейчас
1. Нет 64-битной Linux-среды. WSL enumeration вернул `E_ACCESSDENIED`; Linux engine Docker не запущен.
2. Прямой `git` / `repo` к GitHub не проходит: локальный прокси `127.0.0.1` недоступен.
3. Нет USB-кабеля — диагностика только через ADB (чтение), без Fastboot/Recovery.

## Что можно сделать на Windows сейчас
- Проверить и зафиксировать manifest, хеши и журнал синхронизации, когда сеть появится.
- Подготовить конфигурацию оверлея UI, код Viri, матрицу совместимости Sony.
- Подготовить `build-lineage.sh` для будущего запуска на Linux.
- Хранить рабочее дерево LineageOS в Linux-файловой системе на SSD, а не рядом с `adb.exe`.

## Этап `check` (когда Linux будет доступен)
```bash
./build-lineage.sh check
```
Проверяет: `git`, `git-lfs`, `repo`, `python3`, свободное место, ОЗУ.

## Этап `sync`
```bash
VIRSTAK_LINEAGE_TREE=/ssd/android/lineage ./build-lineage.sh sync
```
Инициализирует `lineage-24.0` и выполняет `repo sync`. Зафиксировать manifest revision и хеши.

## Этап `prepare`
```bash
VIRSTAK_LINEAGE_TREE=/ssd/android/lineage \
  VIRSTAK_SOURCE_ZIP=/ssd/lineage-24.0-...-pdx215-signed.zip \
  ./build-lineage.sh prepare
```
Требуется проверенный установочный ZIP LineageOS 24.0 для `pdx215` (хеш сверяется с опубликованным LineageOS).

## Этап `build`
```bash
VIRSTAK_LINEAGE_TREE=/ssd/android/lineage ./build-lineage.sh build
```
Собирает чистую LineageOS 24.0. Результат: установочный ZIP + `boot.img` + логи + SHA-256.

Только после чистой сборки добавляются изменения VIRSTAK OS (Launcher, темы, SystemUI, Viri, Sony).
