# Матрица совместимости функций Sony для `pdx215`

## Источник данных
Выборочный снимок 18 APK с заводской Android 13 (`61.2.A.0.472A`) сохранён в `analysis/stock-android13/apk/`. Хэши сверились с `SHA256SUMS.txt`.

## Функции и статус

| Функция | Пакеты | Местоположение в заводской системе | Статус на LineageOS 24.0 | Требуется для переноса |
| --- | --- | --- | --- | --- |
| Photography Pro | `com.sonymobile.photopro`, `.cameracommon`, `.permission`, `.addon.permission` | `/product/priv-app` | ⬜ Не проверено | Camera HAL, privileged permissions, framework, сертификаты |
| Cinema Pro | `com.sonymobile.cinemapro`, `.cameracommon` | `/product/app` | ⬜ Не проверено | Камера, медиа HAL, `liblut3d_converter.so` |
| Game Enhancer | `com.sonymobile.gameenhancer`, `.api`, `.browser`, `.monitor` | Система | ⬜ Не проверено | Сервисы производительности, привилегии |
| Side Sense | `com.sonymobile.sidesenseapp` | Система | ⬜ Не проверено | Sony framework, жесты/ввод, привилегии |
| Sound Enhancement | `com.sonyericsson.soundenhancement`, `.audioutil` | Система | ⬜ Не проверено | Audio HAL, эффекты, конфиги |
| Dolby Atmos / DSEE | `com.dolby.daxservice`, `com.dolby.daxappui2` | `/system_ext/priv-app/` | ⬜ Не проверено | Vendor audio HAL, лицензии Dolby |
| Battery Care | `com.sonymobile.smartcharger`, `.superstamina`, `.staminalevel` | Система | ⬜ Не проверено | Charger HAL, системные права |
| Профили дисплея | `.colorgamut`, `.whitebalance`, `.displaybooster`, `.sunlightbooster` | Система | ⬜ Не проверено | Display HAL, калибровка |
| Кнопка камеры / ассистента | — | — | ⬜ Не исследовано | keylayout, политика кнопки, системная роль ассистента |

## Правила переноса
1. APK переносятся только после анализа `uses-library`, разрешений, shared UID, сертификатов и зависимых `.so`.
2. Архив APK от Android 11 не заменяет извлечение blobs из установочного ZIP LineageOS 24.0.
3. Закрытые функции Sony не предполагаются сохранёнными на LineageOS.
