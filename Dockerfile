FROM --platform=linux/amd64 ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TERM=dumb

# Install all build dependencies
RUN apt-get update && apt-get install -y \
    autoconf \
    automake \
    bison \
    build-essential \
    cmake \
    debhelper \
    debootstrap \
    dosfstools \
    dh-dkms \
    dkms \
    elfutils \
    flex \
    generate-ninja \
    git \
    grub-common \
    grub-efi-amd64-bin \
    grub-pc-bin \
    libbfd-dev \
    libdrm-dev \
    libdw-dev \
    libdwarf-dev \
    libelf-dev \
    libfl-dev \
    libfreetype6-dev \
    libgif-dev \
    libicns-dev \
    libicu-dev \
    libinput-dev \
    libjpeg-dev \
    libncurses-dev \
    libopenexr-dev \
    libpng-dev \
    libtiff-dev \
    libudev-dev \
    libwebp-dev \
    mtools \
    ninja-build \
    xorriso \
    zlib1g-dev \
    squashfs-tools \
    sudo \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /build
