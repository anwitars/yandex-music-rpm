#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"$PROJECT_ROOT/scripts/install-dependencies.sh"
"$PROJECT_ROOT/scripts/build.sh"

RPM_FILE="$(find "$PROJECT_ROOT/dist" -maxdepth 1 -name 'yandex-music-*.rpm' -print \
    | sort -V \
    | tail -n1)"

if [[ -z "$RPM_FILE" ]]; then
    echo "No RPM found in dist/" >&2
    exit 1
fi

sudo dnf install -y "$RPM_FILE"
