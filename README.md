# Yandex Music for Fedora

[![Latest Release](https://img.shields.io/github/v/release/anwitars/yandex-music-rpm)](https://github.com/anwitars/yandex-music-rpm/releases/latest)

Unofficial RPM packaging for the Yandex Music desktop application, targeting Fedora.

This project downloads the official Yandex Music Debian package and repackages it as an RPM for Fedora.

## Installation

### Download RPM

Download the latest RPM from [GitHub Releases](https://github.com/anwitars/yandex-music-rpm/releases/latest).

Install it with:

```bash
sudo dnf install ./yandex-music-*.rpm
```

### Manually

Clone the repository and run:

```bash
git clone https://github.com/anwitars/yandex-music-rpm.git
cd yandex-music-rpm
./install.sh
```

The installer automatically installs missing build dependencies, downloads the latest official Yandex Music Debian package, builds an RPM locally, and installs it using DNF.

## Requirements

- Fedora Linux (tested on Fedora 45)
- sudo privileges

The prebuilt RPM requires no build tools.

### Build Dependencies

When building from source, the following tools are required:

- curl
- jq
- dpkg
- rpm-build

The installer automatically detects and installs missing dependencies.

### Manually Install Dependencies

If you want to build without using the installer:

```bash
sudo dnf install curl jq dpkg rpm-build
```

## Uninstallation

```bash
sudo dnf remove yandex-music
```

## Disclaimer

This is an unofficial community packaging project. Yandex Music is owned by Yandex. This project does not distribute the original application binaries; it downloads them from Yandex's official distribution endpoint.
