#!/bin/bash

# Build release Flatpak
# Usage: ./scripts/build-release.sh

set -e

VERSION=$(grep "version:" io.github.tuner_labs.tuner.yml | awk '{print $NF}' | tr -d "'\"")
APP_ID="io.github.tuner_labs.tuner"

echo "Building Flatpak release: $VERSION"

# Clean previous builds
rm -rf builddir
rm -f $APP_ID.flatpak

# Build
meson setup builddir -Dbuildtype=release
meson install -C builddir

# Create Flatpak bundle
flatpak-builder --user --install \
    --repo=repo \
    build-dir \
    io.github.tuner_labs.tuner.yml

# Export as bundle
flatpak build-bundle repo $APP_ID.flatpak $APP_ID

echo "✓ Release build complete: $APP_ID.flatpak"
echo "Install with: flatpak install --user $APP_ID.flatpak"