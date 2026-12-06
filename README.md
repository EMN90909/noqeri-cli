# noqeri-cli / Nodules client 0.3.0

The portable Noqeri command-line client and package manager. It can validate, build, test, package, install and publish Noqeri projects and `.ndl` Nodules.

## Build an installable CLI

The build target produces a native executable for the selected device target:

    make build TARGET=x86_64-linux
    make install PREFIX=$HOME/.local
    noqeri --version

Use `TARGET` values supported by the installed Noqeri SDK (for example `x86_64-linux`, `aarch64-linux`, `x86_64-macos`, or `aarch64-macos`). The output is written to `dist/noqeri` and can be copied to another device with the same target ABI.

For cross-device release builds:

    make release TARGET=aarch64-linux

## Development

    noqeri check src/cli.noqeri
    noqeri test tests
    make package

The canonical distribution archive is a deterministic `.ndl` tar.gz containing the manifest, source, docs and tests.
