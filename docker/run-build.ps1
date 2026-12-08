# VIRSTAK OS — запуск сборки LineageOS 24.0 в Docker из Windows PowerShell
# Использование: .\docker\run-build.ps1 {check|sync|prepare|build}
#
# Переменные окружения Windows (задаются перед запуском):
#   $env:VIRSTAK_SOURCE_ZIP="D:\Android\Sony-XQ-BC72\lineage-24.0-...-pdx215-signed.zip"
#   $env:VIRSTAK_LINEAGE_TREE="D:\Android\LineageOS\pdx215\lineage"
#   $env:VIRSTAK_BUILD_JOBS="8"

$action = if ($args.Count -gt 0) { $args[0] } else { "check" }

# Проверка Docker
docker info >$null 2>&1 || {
    Write-Error "Docker Desktop не запущен или Linux engine недоступен. Запустите Docker Desktop."
    exit 1
}

# Имя образа
$imageName = "virstak-os-lineageos-24"

# Сборка образа (если ещё не собран)
if (-not (docker images -q $imageName)) {
    Write-Host "Сборка Docker-образа $imageName..." -ForegroundColor Cyan
    docker build -t $imageName docker/ 2>&1
}

# Подготовка volumes
$treeHost = if ($env:VIRSTAK_LINEAGE_TREE) { $env:VIRSTAK_LINEAGE_TREE } else { "D:\Android\LineageOS\pdx215\lineage" }
$zipHost  = if ($env:VIRSTAK_SOURCE_ZIP)  { $env:VIRSTAK_SOURCE_ZIP }  else { "" }

# Проверка наличия ZIP для этапа prepare
if ($action -eq "prepare" -and -not $zipHost) {
    Write-Error "Для этапа prepare задайте VIRSTAK_SOURCE_ZIP (путь к установочному ZIP LineageOS 24.0)."
    exit 1
}

# Проверка существования хостовых путей
if (-not (Test-Path $treeHost)) {
    Write-Host "Создаём директорию дерева來源: $treeHost" -ForegroundColor Yellow
    New-Item -ItemType Directory -Force -Path $treeHost | Out-Null
}

# Docker run
$dockerArgs = @(
    "run", "--rm", "-it",
    "-v", "$treeHost:/home/lineage/android/lineage",
    "-w", "/home/lineage/android/lineage",
    "-e", "VIRSTAK_LINEAGE_TREE=/home/lineage/android/lineage",
    "-e", "VIRSTAK_BUILD_JOBS=$env:VIRSTAK_BUILD_JOBS",
)

if ($zipHost) {
    $dockerArgs += "-v", "$zipHost:/tmp/source.zip:ro"
    $dockerArgs += "-e", "VIRSTAK_SOURCE_ZIP=/tmp/source.zip"
}

$dockerArgs += $imageName, "build-lineage.sh", $action

Write-Host "Запуск: docker $dockerArgs" -ForegroundColor Cyan
docker @dockerArgs
