#!/bin/bash
set -e

echo "🚀 Setting up tuner development environment..."

# Detect OS
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if command -v apt &> /dev/null; then
        echo "📦 Installing dependencies (Ubuntu/Debian)..."
        sudo apt update
        sudo apt install -y \
            build-essential meson ninja-build \
            valac libgtk-3-dev libgee-dev libsoup-3.0-dev \
            gstreamer1.0-dev libgstreamer-plugins-base1.0-dev \
            rustc cargo rustfmt clippy \
            flatpak flatpak-builder
    elif command -v dnf &> /dev/null; then
        echo "📦 Installing dependencies (Fedora)..."
        sudo dnf install -y \
            @development-tools meson ninja-build \
            vala gtk3-devel libgee-devel libsoup-devel \
            gstreamer1-devel gstreamer1-plugins-base-devel \
            rust cargo clippy \
            flatpak flatpak-builder
    fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "📦 Installing dependencies (macOS)..."
    brew install meson vala gtk+3 libgee libsoup gstreamer gstreamer-plugins-base flatpak
fi

# Initialize submodules
echo "📚 Initializing git submodules..."
git submodule update --init --recursive

# Build tuner-core
echo "🔨 Building tuner-core..."
cd tuner-core
cargo build
cargo test
cd ..

# Setup Meson
echo "🔨 Setting up meson build..."
meson setup builddir -Dbuildtype=debug

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "  Debug build: meson compile -C builddir"
echo "  Run app:     ./builddir/io.github.tuner_labs.tuner"
echo "  Flatpak:     ./scripts/build-flatpak.sh"