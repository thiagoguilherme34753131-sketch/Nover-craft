#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
command -v git >/dev/null || { echo "Instale Git."; exit 1; }
[ -n "${JAVA_HOME:-}" ] || { echo "Configure JAVA_HOME com um JDK."; exit 1; }
if [ ! -d Amethyst-Android/.git ]; then
  git clone --recursive https://github.com/AngelAuraMC/Amethyst-Android.git
else
  git -C Amethyst-Android pull --rebase
  git -C Amethyst-Android submodule update --init --recursive
fi
python3 scripts/brand.py || true
cd Amethyst-Android
chmod +x gradlew
./gradlew :app_pojavlauncher:assembleDebug
echo "APK em app_pojavlauncher/build/outputs/apk/debug/"
