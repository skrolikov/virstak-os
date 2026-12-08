#!/usr/bin/env bash
# VIRSTAK OS — этапная сборка LineageOS 24.0 для pdx215 внутри Docker.
# Выполнять на хосте (Windows) из PowerShell:
#   ./docker/run-build.sh {check|sync|prepare|build}
#
# Переменные окружения:
#   VIRSTAK_LINEAGE_TREE  — путь к рабочему дереву LineageOS внутри контейнера
#                           (по умолчанию /home/lineage/android/lineage)
#   VIRSTAK_SOURCE_ZIP    — путь к проверенному установочному ZIP LineageOS 24.0 pdx215
#                           (требуется для этапа prepare)
#   VIRSTAK_JAVA_HOME     — путь к JDK 8 (по умолчанию /usr/lib/jvm/java-8-openjdk-amd64)
#   VIRSTAK_BUILD_JOBS    — число параллельных задач (по умолчанию 8, для 32 ГБ ОЗУ)
set -euo pipefail

BRANCH="lineage-24.0"
DEVICE="pdx215"
TREE="${VIRSTAK_LINEAGE_TREE:-/home/lineage/android/lineage}"
ACTION="${1:-check}"
JOBS="${VIRSTAK_BUILD_JOBS:-8}"

require_root_tree() {
  if [[ ! -f "$TREE/build/envsetup.sh" ]]; then
    echo "LineageOS source tree not found: $TREE" >&2
    exit 1
  fi
}

case "$ACTION" in
  check)
    echo "VIRSTAK OS — проверка среды сборки (Docker)"
    echo "Branch: $BRANCH  Device: $DEVICE  Tree: $TREE  Jobs: $JOBS"
    echo ""
    echo "Доступные ресурсы:"
    df -h /home/lineage || true
    free -h || true
    nproc || true
    for binary in git git-lfs repo python3 java javac; do
      if command -v "$binary" >/dev/null 2>&1; then
        echo "OK: $binary $(command -v "$binary")"
      else
        echo "MISSING: $binary" >&2
      fi
    done
    echo ""
    echo "Java версия:"
    java -version 2>&1 || true
    ;;
  sync)
    command -v repo >/dev/null 2>&1 || { echo "repo is required" >&2; exit 1; }
    mkdir -p "$TREE"
    cd "$TREE"
    repo init -u https://github.com/LineageOS/android.git -b "$BRANCH" --git-lfs --no-clone-bundle
    repo sync -c -j"$JOBS" --no-clone-bundle --optimized-fetch --prune
    echo "Синхронизация завершена. Manifest и хеши зафиксированы в .repo/manifests/ и .repo/manifest.xml"
    ;;
  prepare)
    require_root_tree
    if [[ -z "${VIRSTAK_SOURCE_ZIP:-}" || ! -f "$VIRSTAK_SOURCE_ZIP" ]]; then
      echo "Set VIRSTAK_SOURCE_ZIP to a verified LineageOS 24.0 pdx215 installer ZIP." >&2
      exit 1
    fi
    source_zip="$(realpath "$VIRSTAK_SOURCE_ZIP")"
    cd "$TREE"
    source build/envsetup.sh
    breakfast "$DEVICE" || true
    if [[ ! -f device/sony/pdx215/extract-files.py ]]; then
      echo 'Device tree was not fetched; inspect the breakfast error.' >&2
      exit 1
    fi
    (cd device/sony/pdx215 && ./extract-files.py "$source_zip")
    breakfast "$DEVICE"
    ;;
  build)
    require_root_tree
    cd "$TREE"
    source build/envsetup.sh
    breakfast "$DEVICE"
    BRUNCH_JOBS="$JOBS" brunch "$DEVICE"
    echo "Build output: $OUT"
    ;;
  *)
    echo 'Usage: build-lineage.sh {check|sync|prepare|build}' >&2
    exit 2
    ;;
esac
