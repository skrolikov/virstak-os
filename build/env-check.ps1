# VIRSTAK OS — environment check for Windows (pre-build diagnostics).
# Run: powershell -ExecutionPolicy Bypass -File build/env-check.ps1
# Does not modify the phone and does not require a USB cable.

$Errors = @()

function Check-Binary($name) {
    if (Get-Command $name -ErrorAction SilentlyContinue) {
        Write-Host "OK: $name found" -ForegroundColor Green
    } else {
        Write-Host "MISSING: $name" -ForegroundColor Red
        $Errors += "Missing $name"
    }
}

function Check-Dir($path, $label) {
    if (Test-Path $path) {
        Write-Host "OK: $label exists ($path)" -ForegroundColor Green
    } else {
        Write-Host "MISSING: $label ($path)" -ForegroundColor Yellow
        $Errors += "Missing $label"
    }
}

Write-Host "=== VIRSTAK OS environment (Windows) ===" -ForegroundColor Cyan
Write-Host "Date: $(Get-Date)" -ForegroundColor Gray
Write-Host ""

Write-Host "--- Binaries ---"
Check-Binary git
Check-Binary git-lfs
Check-Binary python3
Check-Binary adb
Check-Binary fastboot
Check-Binary repo

Write-Host ""
Write-Host "--- Project directories ---"
Check-Dir "D:\Android\platform-tools\virstak-os" "virstak-os root"
Check-Dir "D:\Android\platform-tools\virstak-os\analysis\stock-android13\apk" "Android 13 APK snapshot"
Check-Dir "D:\Android\LineageOS\pdx215" "LineageOS source tree location"
Check-Dir "D:\Android\Sony-XQ-BC72" "Sony-XQ-BC72 firmware"
Check-Dir "D:\Android\backup\stock-android11\apk" "Android 11 APK backup"

Write-Host ""
Write-Host "--- Phone (read-only via ADB) ---"
if (Get-Command adb -ErrorAction SilentlyContinue) {
    $models = adb shell getprop ro.product.model 2>$null
    if ($LASTEXITCODE -eq 0 -and $models) {
        Write-Host "OK: ADB sees device: $models" -ForegroundColor Green
    } else {
        Write-Host "WARNING: ADB does not see the device (no USB cable or debugging disabled)" -ForegroundColor Yellow
    }
} else {
    Write-Host "Skipped: adb not found" -ForegroundColor Gray
}

Write-Host ""
Write-Host "=== Summary ==="
if ($Errors.Count -eq 0) {
    Write-Host "All checks passed." -ForegroundColor Green
    exit 0
} else {
    Write-Host "Found issues: $($Errors.Count)" -ForegroundColor Red
    $Errors | ForEach-Object { Write-Host "- $_" -ForegroundColor Red }
    exit 1
}
