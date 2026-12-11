#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

REQUIRED_PACKAGES=(
    curl
    jq
    dpkg
    rpm-build
)

MISSING_PACKAGES=()

for package in "${REQUIRED_PACKAGES[@]}"; do
    if ! rpm -q "$package" &>/dev/null; then
        MISSING_PACKAGES+=("$package")
    fi
done

if (("${#MISSING_PACKAGES[@]}")); then
    echo "Installing missing dependencies: ${MISSING_PACKAGES[*]}"
    sudo dnf install -y "${MISSING_PACKAGES[@]}"
fi

"$PROJECT_ROOT/scripts/build.sh"

RPM_FILE="$(find "$PROJECT_ROOT/dist" -maxdepth 1 -name 'yandex-music-*.rpm' -print \
    | sort -V \
    | tail -n1)"

if [[ -z "$RPM_FILE" ]]; then
    echo "No RPM found in dist/" >&2
    exit 1
fi

sudo dnf install -y "$RPM_FILE"
