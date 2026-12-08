#!/usr/bin/env bash
# Host-only workflow for a clean pdx215 LineageOS build. No adb/fastboot writes.
set -eo pipefail

branch=lineage-24.0
device=pdx215
tree="${VIRSTAK_LINEAGE_TREE:-$HOME/android/lineage}"
action="${1:-check}"

require_linux() {
  if [[ "$(uname -s)" != Linux ]]; then
    echo 'This workflow requires Linux.' >&2
    exit 1
  fi
}

require_tree() {
  if [[ ! -f "$tree/build/envsetup.sh" ]]; then
    echo "LineageOS source tree not found: $tree" >&2
    exit 1
  fi
}

require_linux

case "$action" in
  check)
    echo "Source tree: $tree"
    echo 'Available resources:'
    df -h "$HOME"
    free -h
    for binary in git git-lfs repo python3; do
      if ! command -v "$binary" >/dev/null 2>&1; then
        echo "Missing: $binary" >&2
      fi
    done
    echo 'Check packages and capacity against the current LineageOS pdx215 build guide.'
    ;;
  sync)
    command -v repo >/dev/null 2>&1 || { echo 'repo is required' >&2; exit 1; }
    mkdir -p "$tree"
    cd "$tree"
    repo init -u https://github.com/LineageOS/android.git -b "$branch" --git-lfs --no-clone-bundle
    repo sync
    ;;
  prepare)
    require_tree
    if [[ -z "${VIRSTAK_SOURCE_ZIP:-}" || ! -f "$VIRSTAK_SOURCE_ZIP" ]]; then
      echo 'Set VIRSTAK_SOURCE_ZIP to a verified LineageOS 24.0 pdx215 installer ZIP.' >&2
      exit 1
    fi
    source_zip="$(realpath "$VIRSTAK_SOURCE_ZIP")"
    cd "$tree"
    # The first breakfast may stop at missing vendor makefiles after fetching device code.
    source build/envsetup.sh
    breakfast "$device" || true
    if [[ ! -f device/sony/pdx215/extract-files.py ]]; then
      echo 'Device tree was not fetched; inspect the breakfast error.' >&2
      exit 1
    fi
    (cd device/sony/pdx215 && ./extract-files.py "$source_zip")
    breakfast "$device"
    ;;
  build)
    require_tree
    cd "$tree"
    source build/envsetup.sh
    breakfast "$device"
    brunch "$device"
    echo "Build output: $OUT"
    ;;
  *)
    echo 'Usage: build-lineage.sh {check|sync|prepare|build}' >&2
    exit 2
    ;;
esac
