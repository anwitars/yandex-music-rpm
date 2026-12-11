# Yandex Music for Fedora

Unoffical RPM packaging for the Yandex Music desktop application.

This project downloads the official Yandex Music Debian package and repackages it as an RPM for Fedora.

## Installation

### Manually

Clone the repository and run:

```bash
git clone https://github.com/anwitars/yandex-music-rpm.git
cd yandex-music-rpm
./install.sh
```

The installer builds the RPM locally and installs it using DNF.

## Requirements

- curl
- jq
- dpkg-deb
- rpm-build
- sudo privileges

The installer script automatically detects and installs missing dependencies.

### Manually Install Dependencies

If you wish to build the rpm without using the installer (which installs it onto the system), you need to install the dependencies manually:

```bash
sudo dnf install curl jq dpkg rpm-build
```

## Uninstallation

```bash
sudo dnf remove yandex-music
```

## Disclaimer

This is an unofficial community packaging project. Yandex Music is owned by Yandex. This project does not distribute the original application binaries; it downloads them from Yandex's official distribution endpoint.
