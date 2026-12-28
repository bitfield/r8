[![Crate](https://img.shields.io/crates/v/r8asm.svg)](https://crates.io/crates/r8asm)
[![Docs](https://docs.rs/r8asm/badge.svg)](https://docs.rs/r8asm)
![CI](https://github.com/bitfield/r8/actions/workflows/ci.yml/badge.svg)
![Audit](https://github.com/bitfield/r8/actions/workflows/audit.yml/badge.svg)
![Maintenance](https://img.shields.io/badge/maintenance-actively--developed-brightgreen.svg)

An assembler for the R8 fantasy retro CPU architecture.

# Installation

With Cargo:

```sh
cargo install --locked r8asm
```

Otherwise, download and install the latest release for your platform here:

* [https://github.com/bitfield/r8/releases/latest](https://github.com/bitfield/r8/releases/latest)

# Usage

## Assembling R8 source files

Prepare your program in a text file, and run:

```sh
r8asm my_prog.asm
```

If the program assembles correctly, this will produce a `my_prog.bin` file you can run with the monitor.

Use the `--list` switch to also produce a listing to the console:

```sh
r8asm --list my_prog.asm
```

```txt
C000              RAM_TEST:
C000 19 FD FF         ld cd, 0xFFFD  ; top of possible RAM
C003 10 02            ld a, 0x02
```

## Disassembling R8 binary files

Use the `--dis` switch to disassemble a binary file:

```sh
r8asm --dis my_prog.bin
```

This will print the disassembled listing.

## Formatting

The `r8fmt` tool will apply canonical formatting to a source file in place:

```sh
r8fmt my_prog.asm
```

The `--stdout` switch will print the formatted source to standard output instead:

```sh
r8fmt --stdout my_prog.asm
```

```txt
RAM_TEST:
    ld cd, 0xFFFD  ; top of possible RAM
    ld a, 0x02
```

# See also

* [`r8cpu`](https://crates.io/crates/r8cpu): Core types and logic for the R8 architecture.
* [`rx82`](https://crates.io/crates/rx82): A low-level emulator for an R8-based computer system.

# Changelog

* **0.5.0** — split `r8asm` and `r8fmt` into separate binaries
* **0.4.0** — listing and formatting
