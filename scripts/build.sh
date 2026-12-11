#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK_DIR="$(mktemp -d)"

OUTPUT_DIR="$PROJECT_ROOT/dist"
mkdir -p "$OUTPUT_DIR"

trap 'rm -rf "$WORK_DIR"' EXIT

DEB_FILE="$WORK_DIR/yandexmusic.deb"
DOWNLOAD_JSON="$(curl -fsSL https://music-desktop-application.s3.yandex.net/stable/download.json)"
DEB_URL="$(jq -r '.linux' <<< "$DOWNLOAD_JSON")"

if [[ "$DEB_URL" =~ Yandex_Music_amd64_([0-9][0-9A-Za-z.+~_-]*)\.deb$ ]]; then
    RPM_VERSION="${BASH_REMATCH[1]}"
else
    echo "Could not parse version from download URL: $DEB_URL" >&2
    exit 1
fi

echo "Latest Yandex Music version: $RPM_VERSION"

if compgen -G "$OUTPUT_DIR/yandex-music-$RPM_VERSION-*.rpm" > /dev/null; then
    echo "Version $RPM_VERSION is already built. Skipping build."
    exit 0
fi

echo "Downloading Yandex Music..."
curl -fL "$DEB_URL" -o "$DEB_FILE"

echo "Downloaded package:"
du -h "$DEB_FILE"

DEB_VERSION="$(dpkg-deb -f "$DEB_FILE" Version)"
DEB_VERSION="${DEB_VERSION%%-*}"
if [[ "$DEB_VERSION" != "$RPM_VERSION" ]]; then
    echo "Version mismatch: URL says $RPM_VERSION, DEB says $DEB_VERSION" >&2
    exit 1
fi

RPMBUILD_DIR="$WORK_DIR/rpmbuild"
mkdir -p "$RPMBUILD_DIR"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}
cp "$DEB_FILE" "$RPMBUILD_DIR/SOURCES/yandexmusic.deb"

rpmbuild -bb \
    --define "_topdir $RPMBUILD_DIR" \
    --define "version $RPM_VERSION" \
    "$PROJECT_ROOT/packaging/yandex-music.spec"

cp "$RPMBUILD_DIR/RPMS/x86_64/"*.rpm "$OUTPUT_DIR/"
echo "RPM saved to: $OUTPUT_DIR"
