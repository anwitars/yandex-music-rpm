#!/usr/bin/env bash
set -euo pipefail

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

    if [[ $EUID -ne 0 ]]; then
        sudo dnf install -y "${MISSING_PACKAGES[@]}"
    else
        dnf install -y "${MISSING_PACKAGES[@]}"
    fi
else
    echo "All dependencies are already installed."
fi
