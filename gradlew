#!/usr/bin/env sh
# Gradle wrapper bootstrap script
set -eu
VERSION=8.9
DIST="${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/gradle-$VERSION-bin/local"
mkdir -p "$DIST"
if [ ! -x "$DIST/gradle-$VERSION/bin/gradle" ]; then
  mkdir -p "$DIST"
  curl -fsSL "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip" -o "$DIST/gradle.zip"
  unzip -q "$DIST/gradle.zip" -d "$DIST"
  rm "$DIST/gradle.zip"
fi
exec "$DIST/gradle-$VERSION/bin/gradle" "$@"
