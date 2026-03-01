# Copilot Instructions for Tow-Boot

## Project Overview

Tow-Boot is an opinionated distribution of U-Boot, the open-source bootloader for
embedded systems. The project aims to provide a user-friendly boot firmware with
consistent features across supported boards.

## Technology Stack

- **Build System**: Nix (package manager and build tool)
- **Primary Language**: Nix expressions (`.nix` files)
- **Target**: ARM and AArch64 embedded boards (U-Boot firmware)
- **License**: MIT for Nix packaging; GPL-2.0+ for U-Boot derived code and binaries

## Repository Structure

- `boards/` — Board-specific build definitions (one directory per board, named `${vendor}-${boardName}` in camelCase)
- `modules/` — NixOS-style modules defining build options, hardware support, and Tow-Boot features
- `support/` — Nix overlays, image builder tooling, release scripts, and Docker build shim
- `doc/` — Project documentation (Markdown, rendered to the Tow-Boot website)
- `embedded-linux-os/` — Celun-based embedded Linux for touch installer apps
- `.ci/` — CI helper expressions
- `.github/workflows/` — GitHub Actions CI workflows

## Build System

This project uses **Nix** exclusively for builds. Key commands:

```shell
# Build a specific board (e.g., uBoot-sandbox for testing)
nix-build -A uBoot-sandbox

# Build with a custom U-Boot source
nix-build --arg src ~/path/to/u-boot -A uBoot-sandbox

# Build documentation
nix-build doc/

# Docker build shim (alternative to installing Nix)
./support/docker/build.sh -A uBoot-sandbox
```

## Conventions

- Board directories use `${vendor}-${boardName}` naming in camelCase
- Each board has a `default.nix` with device configuration using the NixOS module system
- Hardware support is organized by SoC vendor under `modules/hardware/`
- Use `callPackage` for dependency injection (standard Nix pattern)
- Kconfig options are managed through structured config in `modules/kconfig.nix`
- The `.gitignore` excludes `tmp`, `result`, and `result-*` (Nix build outputs)

## Development Notes

- A Linux host with Nix installed is required for development
- Use `nix-shell` with `shell.nix` for a development environment with common tools
- Cross-compilation is handled automatically by the Nix build system
- The `uBoot-sandbox` board can be used for quick testing without real hardware
- CI uses `DeterminateSystems/nix-installer-action` for Nix setup in GitHub Actions

## When Making Changes

- Keep Nix expressions consistent with existing style (use `inherit`, `callPackage`, etc.)
- Board configurations should follow the existing module option patterns in `modules/`
- Test changes with the sandbox board when possible: `nix-build -A uBoot-sandbox`
- Documentation changes in `doc/` should follow existing Markdown conventions
- Workflow changes should maintain compatibility with the Nix-based build pipeline
