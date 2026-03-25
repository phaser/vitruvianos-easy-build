#!/bin/bash
set -e

export TERM=xterm

cd /build

# Clone if not already cloned
if [ ! -d ".git" ]; then
    git clone https://github.com/VitruvianOS/Vitruvian.git .
    git submodule update --init --recursive
fi

# Build tools
if [ ! -d "buildtools" ]; then
    mkdir -p buildtools generated.x86
fi

cd buildtools
cmake -DBUILDTOOLS_MODE=1 .. -GNinja
ninja

# Setup environment and configure
cd ../generated.x86
../build/scripts/setupenv.sh
../configure --chroot-build

# Build
ninja

# Create .deb packages
cpack

# Create live ISO image
../build/scripts/mkiso.sh
