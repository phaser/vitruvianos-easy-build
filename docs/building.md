# Building VitruvianOS

Source: https://wiki.v-os.dev/docs/getting-started/building/

## Prerequisites

- cmake >= 3.25
- gcc >= 8
- libinput >= 1.16.4-3
- ninja

Install dependencies:

```bash
sudo apt install -y autoconf automake bison build-essential cmake debhelper debootstrap dh-dkms dkms elfutils flex generate-ninja git grub-common grub-efi-amd64-bin grub-pc-bin libbfd-dev libdrm-dev libdw-dev libdwarf-dev libelf-dev libfl-dev libfreetype6-dev libgif-dev libicns-dev libicu-dev libinput-dev libjpeg-dev libncurses-dev libopenexr-dev libpng-dev libtiff-dev libudev-dev libwebp-dev linux-headers-$(uname -r) mtools ninja-build xorriso zlib1g-dev squashfs-tools --fix-missing
```

## Obtaining Source Code

```bash
git clone https://github.com/VitruvianOS/Vitruvian.git
```

## Build Process

1. Update submodules and create directories:

```bash
git submodule update --init --recursive
mkdir buildtools/ && mkdir generated.x86/
```

2. Build tools compilation:

```bash
cd buildtools/
cmake -DBUILDTOOLS_MODE=1 .. -GNinja
ninja
```

3. Environment setup and main build:

```bash
cd ../generated.x86
../build/scripts/setupenv.sh
../configure --chroot-build
ninja
```

The setupenv script uses debootstrap to bootstrap a minimal Debian Trixie (amd64) environment and installs required development packages.

## Configure Options

- `--build-type=TYPE` (Debug/Release/Workflow; default: Debug)
- `--arch=ARCH` (default: x86_64)
- `--chroot-build` (enables chroot-based compilation)
- `--chroot-path=PATH` (custom chroot location)

## Post-Build

### Creating .deb packages

```bash
cpack
```

Run from the `generated.x86` directory.

### Creating a live ISO image

```bash
chmod +x ../build/scripts/mkiso.sh
../build/scripts/mkiso.sh
```

### Creating a raw disk image

```bash
chmod +x ../build/scripts/mkraw.sh
../build/scripts/mkraw.sh
```

Currently, x86_64 is the only supported architecture. arm64 is listed as unsupported.
