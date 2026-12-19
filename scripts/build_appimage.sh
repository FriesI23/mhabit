#!/bin/bash
# Copyright 2026 Fries_I23
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

set -euo pipefail

cd "$(dirname "$0")/.."
if [[ $(uname -s) != Linux ]]; then
    echo "AppImage packaging requires a Linux host." >&2
    exit 1
fi

arch=$(uname -m)
case "$arch" in
    aarch64) flutter_arch=arm64 ;;
    x86_64) flutter_arch=x64 ;;
    *) echo "Unsupported architecture: $arch" >&2; exit 1 ;;
esac

appimage_mise() {
    mise -C configs/appimage "$@"
}

# Check both platforms, then install only the current host's AppImage inputs.
appimage_mise lock --check

# CI passes the bundle produced by the shared Linux build action.
if [[ $# == 0 ]]; then
    flutter build linux --release --flavor f_generic
fi
bundle=${1:-build/linux/$flutter_arch/f_generic/release/bundle}
if [[ ! -x "$bundle/mhabit" || ! -s "$bundle/lib/libapp.so" ]]; then
    echo "Invalid Linux release bundle: $bundle" >&2
    exit 1
fi

channel=${APPIMAGE_UPDATE_CHANNEL:-latest}
case "$channel" in
    latest|latest-pre) ;;
    *) echo "Unsupported AppImage update channel: $channel" >&2; exit 1 ;;
esac

appimage_mise install --locked http:mhabit-{appimagetool,zsync,runtime,icu,noto,noto-license}
tool=$(appimage_mise which appimagetool)
runtime=$(appimage_mise which appimage-runtime)
zsync=$(appimage_mise which zsync.deb)
icu=$(appimage_mise which icu.deb)
font=$(appimage_mise which NotoSansCJKsc-Regular.otf)
font_license=$(appimage_mise which NotoSansCJK.LICENSE.txt)

out="$PWD/build/appimage"
mkdir -p "$out"
work=$(mktemp -d "$out/tmp.XXXXXX")
trap 'rm -rf "$work"' EXIT
app="$work/TableHabit.AppDir"
id=io.github.friesi23.mhabit
licenses="$app/usr/share/licenses/$id"

dpkg-deb -x "$zsync" "$work/zsync"
export PATH="$work/zsync/usr/bin:$PATH"

mkdir -p "$app/usr/bin" "$app/usr/lib" "$licenses"
cp -a "$bundle/." "$app/usr/bin/"
# A previous flutter test can leave a test-only manifest with absolute paths.
rm -f "$app/usr/bin/lib/native_assets.json"
# The transitive JNI bridge is unused on Linux and links to the build JDK.
rm -f "$app/usr/bin/lib/libdartjni.so"
install -Dm755 configs/appimage/AppRun "$app/AppRun"
install -Dm644 "configs/flatpak_builder/$id.desktop" "$app/usr/share/applications/$id.desktop"
# Ubuntu 22.04's AppStream 0.15.2 rejects these newer optional URL types.
mkdir -p "$app/usr/share/metainfo"
xmlstarlet ed -d "/component/url[@type='vcs-browser' or @type='contribute']" \
    "configs/flatpak_builder/$id.metainfo.xml" > "$app/usr/share/metainfo/$id.appdata.xml"
icon="usr/share/icons/hicolor/1024x1024/apps/$id.png"
install -Dm644 assets/logo/macos-1024x1024.png "$app/$icon"
ln -s "usr/share/applications/$id.desktop" "$app/$id.desktop"
ln -s "$icon" "$app/$id.png"
ln -s "$id.png" "$app/.DirIcon"
desktop-file-validate "$app/$id.desktop"

install -Dm644 "$font" "$app/usr/share/fonts/${font##*/}"
install -m644 "$font_license" "$licenses/NotoSansCJK.LICENSE.txt"

icu_package=$(dpkg-deb -f "$icu" Package)
icu_major=${icu_package#libicu}
dpkg-deb -x "$icu" "$work/icu"
for lib in icui18n icuuc icudata; do
    install -m644 "$work/icu/usr/lib/$arch-linux-gnu/lib$lib.so.$icu_major" "$app/usr/lib/"
done
# Keep the first unversioned probe from loading a host development library.
ln -s "libicui18n.so.$icu_major" "$app/usr/lib/libicui18n.so"
install -m644 "$work/icu/usr/share/doc/$icu_package/copyright" "$licenses/icu.txt"

secret_soname=$(appimage_mise vars secret_soname)
secret_package=$(appimage_mise vars secret_package)
secret_license=$(appimage_mise vars secret_license)
install -m644 "$(pkg-config --variable=libdir libsecret-1)/$secret_soname" "$app/usr/lib/"
install -m644 "/usr/share/doc/$secret_package/copyright" "$licenses/libsecret.txt"
install -m644 "/usr/share/common-licenses/$secret_license" "$licenses/"

cd "$work"
image="mhabit-$arch.AppImage"
update="gh-releases-zsync|FriesI23|mhabit|$channel|$image.zsync"
ARCH="$arch" "$tool" --appimage-extract-and-run \
    --runtime-file "$runtime" -u "$update" "$app" "$image"
test -s "$image.zsync"
test "$(./"$image" --appimage-updateinformation)" = "$update"
sha256sum "$image" > "$image.sha256"
mv "$image" "$image.zsync" "$image.sha256" "$out/"
echo "Built $out/$image"
