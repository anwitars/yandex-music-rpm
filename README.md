# Yandex Music для Fedora

[![Последний
релиз](https://img.shields.io/github/v/release/anwitars/yandex-music-rpm)](https://github.com/anwitars/yandex-music-rpm/releases/latest)

Неофициальная RPM-упаковка настольного приложения Яндекс Музыки для
Fedora.

Этот проект загружает официальный Debian-пакет Яндекс Музыки и
перепаковывает его в формат RPM для Fedora.

## Установка

### Скачать RPM-пакет

Скачайте последнюю версию RPM из [GitHub
Releases](https://github.com/anwitars/yandex-music-rpm/releases/latest).

Установите его:

``` bash
sudo dnf install ./yandex-music-*.rpm
```

### Установка из исходного кода

Клонируйте репозиторий и запустите:

``` bash
git clone https://github.com/anwitars/yandex-music-rpm.git
cd yandex-music-rpm
./install.sh
```

Скрипт автоматически устанавливает недостающие зависимости для сборки,
загружает последнюю официальную версию Debian-пакета Яндекс Музыки,
собирает RPM-пакет локально и устанавливает его с помощью DNF.

## Требования

-   Fedora Linux (проверено на Fedora 45)
-   Права `sudo`

Для установки готового RPM-пакета инструменты сборки не требуются.

### Зависимости для сборки

Для сборки из исходного кода необходимы следующие инструменты:

-   `curl`
-   `jq`
-   `dpkg`
-   `rpm-build`

Установщик автоматически проверяет наличие необходимых зависимостей и
устанавливает отсутствующие.

### Установка зависимостей вручную

Если вы хотите собрать пакет без использования установщика:

``` bash
sudo dnf install curl jq dpkg rpm-build
```

## Удаление

``` bash
sudo dnf remove yandex-music
```

## Отказ от ответственности

Это неофициальный проект по созданию RPM-пакета, поддерживаемый
сообществом. Яндекс Музыка является собственностью компании Яндекс.
Данный проект не распространяет оригинальные бинарные файлы приложения,
а загружает их непосредственно из официального источника Яндекса.

---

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

### Build and install from source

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
