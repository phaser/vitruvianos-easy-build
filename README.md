# VitruvianOS Build Environment

This repository contains the build system and tooling for [VitruvianOS](https://github.com/VitruvianOS/Vitruvian) — a desktop operating system built on a Debian base. It provides a Dockerized build environment so you can compile VitruvianOS and produce bootable ISO images without polluting your host system.

## Repository Structure

```
Dockerfile              # Ubuntu 24.04 build container with all dependencies
docker-compose.yml      # Orchestrates the build container
vitruvian_scripts/
  build.sh              # End-to-end build script (clone, compile, package, ISO)
vitruvian-vm/
  disk.qcow2            # QEMU disk image for testing
docs/
  building.md           # Detailed build instructions and configure options
```

## Quick Start

Start the build container and run the full build:

```bash
docker compose up -d
docker compose exec vitruvianos /scripts/build.sh
```

This will clone the VitruvianOS source, compile the toolchain and OS, generate `.deb` packages, and create a live ISO image.

## Building Manually

If you prefer to run steps individually inside the container:

```bash
docker compose run --rm vitruvianos bash
```

Then follow the steps in [docs/building.md](docs/building.md).

## Prerequisites

- Docker (with `linux/amd64` platform support)
- Docker Compose

The container handles all build dependencies (cmake, gcc, ninja, debootstrap, etc.) — see the [Dockerfile](Dockerfile) for the full list.

## License

[MIT](LICENSE) — Cristian Bidea
