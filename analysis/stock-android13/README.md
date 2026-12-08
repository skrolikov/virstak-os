# Выборочный снимок Sony/Dolby APK с Android 13

Источник: подключённый через ADB Sony XQ-BC72, Android 13 `61.2.A.0.472A`, 8 декабря 2026 года. `adb pull` только читал файлы телефона. Сохранены 18 базовых APK (214 616 082 байта); SHA-256 каждого файла — в `SHA256SUMS.txt`, повторная проверка: 18 совпадений из 18. Это не полный дамп разделов, приложений или пользовательских данных. Сведения о пакетах и расположении получены через `pm list packages -f`.

| Пакет | Путь на телефоне |
| --- | --- |
| `com.sonymobile.photopro` | `/product/priv-app/SomcPhotoPro-xxhdpi-release/SomcPhotoPro-xxhdpi-release.apk` |
| `com.sonymobile.cinemapro` | `/product/app/SomcCinemaPro-xxhdpi-release/SomcCinemaPro-xxhdpi-release.apk` |
| `com.sonymobile.cameracommon` | `/product/priv-app/CameraCommon/CameraCommon.apk` |
| `com.sonymobile.cameracommon.permission` | `/product/app/CameraCommonPermission/CameraCommonPermission.apk` |
| `com.sonymobile.gameenhancer` | `/system_ext/priv-app/SomcGameEnhancer/SomcGameEnhancer.apk` |
| `com.sonymobile.gameenhancer.api` | `/system_ext/priv-app/SomcGameEnhancerAPI/SomcGameEnhancerAPI.apk` |
| `com.sonymobile.gameenhancer.browser` | `/system_ext/app/SomcGameEnhancerBrowser/SomcGameEnhancerBrowser.apk` |
| `com.sonymobile.gameenhancer.monitor` | `/system_ext/priv-app/SomcGameEnhancerMonitor/SomcGameEnhancerMonitor.apk` |
| `com.sonymobile.sidesenseapp` | `/system_ext/priv-app/SideSenseApp/SideSenseApp.apk` |
| `com.sonymobile.smartcharger` | `/system_ext/priv-app/SmartCharger-release/SmartCharger-release.apk` |
| `com.sonyericsson.soundenhancement` | `/system_ext/priv-app/SoundEnhancement/SoundEnhancement.apk` |
| `com.sonymobile.audioutil` | `/system_ext/priv-app/ExtendedAudioService/ExtendedAudioService.apk` |
| `com.dolby.daxservice` | `/system_ext/priv-app/daxService/daxService.apk` |
| `com.dolby.daxappui2` | `/system_ext/priv-app/DolbySound/DolbySound.apk` |
| `com.sonymobile.colorgamut` | `/system/priv-app/SomcColorGamut_sharedUserId/SomcColorGamut_sharedUserId.apk` |
| `com.sonymobile.whitebalance` | `/system/app/white-balance_sharedUserId/white-balance_sharedUserId.apk` |
| `com.sonymobile.displaybooster` | `/system/app/DisplayBooster_sharedUserId/DisplayBooster_sharedUserId.apk` |
| `com.sonymobile.displaybooster.pdx215` | `/product/overlay/DisplayBooster-Pdx215.apk` |

APK не копировать автоматически в LineageOS: для работы могут требоваться HAL, framework, привилегии, подпись, политики SELinux и лицензии. Каталог `apk/` исключён из Git.
