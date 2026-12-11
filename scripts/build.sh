#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK_DIR="$(mktemp -d)"

OUTPUT_DIR="$PROJECT_ROOT/dist"
mkdir -p "$OUTPUT_DIR"

rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

trap 'rm -rf "$WORK_DIR"' EXIT

DEB_FILE="$WORK_DIR/yandexmusic.deb"
DOWNLOAD_JSON="$(curl -fsSL https://music-desktop-application.s3.yandex.net/stable/download.json)"
DEB_URL="$(jq -r '.linux' <<< "$DOWNLOAD_JSON")"

echo "Downloading Yandex Music..."
curl -fL "$DEB_URL" -o "$DEB_FILE"

echo "Downloaded package:"
du -h "$DEB_FILE"

VERSION="$(dpkg-deb -f "$DEB_FILE" Version)"
echo "Detected Yandex Music version: $VERSION"

RPM_VERSION="${VERSION%%-*}"
echo "RPM version: $RPM_VERSION"

RPMBUILD_DIR="$WORK_DIR/rpmbuild"
mkdir -p "$RPMBUILD_DIR"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}
cp "$DEB_FILE" "$RPMBUILD_DIR/SOURCES/yandexmusic.deb"

rpmbuild -bb \
    --define "_topdir $RPMBUILD_DIR" \
    --define "version $RPM_VERSION" \
    "$PROJECT_ROOT/packaging/yandex-music.spec"

cp "$RPMBUILD_DIR/RPMS/x86_64/"*.rpm "$OUTPUT_DIR/"
echo "RPM saved to: $OUTPUT_DIR"
