# Contributing to Tow-Boot

Thank you for your interest in contributing to Tow-Boot! This document provides
guidelines and instructions for contributing.

## Prerequisites

- **Linux host** (required for building)
- **Nix package manager** (installed from the [official installer](https://nixos.org/download.html))

If you cannot install Nix on your system, you can use the Docker build shim
as described below.

## Getting Started

### Clone the repository

```shell
git clone https://github.com/cashpilotthrive-hue/Tow-Boot.git
cd Tow-Boot
```

### Enter the development shell

```shell
nix-shell
```

This provides a shell with all the tools needed for development.

### Build and test

Build the sandbox board to verify your setup:

```shell
nix-build -A uBoot-sandbox
```

After a successful build, the `result` symlink points to the build output.

### Build documentation

```shell
nix-build doc/
```

## Using Docker (Alternative)

If you prefer not to install Nix globally, you can use the Docker build shim:

```shell
./support/docker/build.sh -A uBoot-sandbox
```

A `Tow-Boot--nix-store` Docker volume is automatically created to cache the
Nix store between builds.

## Project Structure

| Directory              | Description                                           |
|------------------------|-------------------------------------------------------|
| `boards/`              | Board-specific build definitions                      |
| `modules/`             | NixOS-style modules for build options and hardware    |
| `support/`             | Nix overlays, image builder, release tools            |
| `doc/`                 | Project documentation (Markdown)                      |
| `embedded-linux-os/`   | Embedded Linux for touch installer apps               |
| `.ci/`                 | CI helper expressions                                 |

## Adding a New Board

1. Create a directory under `boards/` following the naming convention:
   `${vendor}-${boardName}` (camelCase)
2. Add a `default.nix` using the NixOS module system — see existing boards
   for examples
3. Hardware support modules live under `modules/hardware/`
4. Test the build: `nix-build -A vendorName-boardName`

## Coding Conventions

- Nix expressions follow the project's existing style (use `inherit`,
  `callPackage`, standard Nix idioms)
- Board names use camelCase: `pine64-pinephoneA64`, `radxa-RockPi4`
- Keep documentation in Markdown under `doc/`

## Submitting Changes

1. Fork the repository and create a feature branch
2. Make your changes and test them locally
3. Ensure the sandbox board still builds: `nix-build -A uBoot-sandbox`
4. Submit a pull request with a clear description of your changes

## License

By contributing, you agree that your contributions will be licensed under the
MIT License (for Nix packaging) and GPL-2.0+ (for U-Boot derived code).
See `COPYING` for details.
