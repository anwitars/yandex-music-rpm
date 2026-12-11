%global __brp_strip %{nil}
%global __brp_strip_comment_note %{nil}

Name:           yandex-music
Version:        %{version}
Release:        1%{?dist}
Summary:        Yandex Music desktop application

License:        LicenseRef-proprietary
URL:            https://music.yandex.ru/

Source0:        yandexmusic.deb
BuildArch:      x86_64

Requires:       gtk3
Requires:       libnotify
Requires:       nss
Requires:       libXScrnSaver
Requires:       libXtst
Requires:       xdg-utils
Requires:       at-spi2-core
Requires:       libuuid
Requires:       libsecret

Recommends:     libappindicator-gtk3

%description
Yandex Music desktop application.

%prep
mkdir -p extracted
cd extracted
ar x %{SOURCE0}
tar -xf data.tar.xz

%install
cp -a extracted/opt %{buildroot}/
cp -a extracted/usr %{buildroot}/
chmod 4755 "%{buildroot}/opt/Яндекс Музыка/chrome-sandbox"

%files
/opt/Яндекс\ Музыка/
/usr/share/applications/yandexmusic.desktop
/usr/share/icons/hicolor/
%doc /usr/share/doc/yandexmusic/changelog.gz

%changelog
* Fri Dec 11 2026 Anwitars <anwitars@users.noreply.github.com> - 5.131.0-1
- Initial Fedora RPM package
