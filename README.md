# FastOS

FastOS is a custom-built Linux distribution, built from scratch following the **Linux From Scratch (LFS)** approach. It runs on **Linux Kernel version 6.6.21 (LTS)** as its core.

This project was created as a deep-dive into Linux operating system architecture — from the kernel and bootloader up through userland — and serves as a portfolio piece demonstrating systems development skills.

## Project Goals

- **Deeply understand Linux**: Learn the full process of building a Linux distro — compiling the kernel, building the toolchain, and assembling the root filesystem by hand — rather than relying on a pre-built distro.
- **Build a system that's fully understood**: Every component in the system is deliberately chosen and compiled from source, to understand exactly how each part works and connects.
- **Create a foundation to build on**: Structured so it can be customized, experimented with, and extended with new features in the future.
- **Demonstrate skills**: Showcase capability in low-level systems programming, Linux internals, and complex build processes.

## Technical Details

| Item | Details |
|---|---|
| Kernel | Linux 6.6.21 (LTS) |
| Base | Custom-built following the Linux From Scratch (LFS) approach |
| Architecture | x86_64 |
| Distribution format | Bootable ISO |

> (https://drive.google.com/file/d/1vcPNWjZetuS9_S90PJ_hVZWE1bbAEeIl/view?usp=sharing)

## Usage (to be expanded)

```bash
# Example: running the ISO with QEMU (commands will be refined to match the actual setup)
qemu-system-x86_64 -cdrom fastos.iso -m 2048
```

## License
MIT

## Author

Developed by [chakronwork](https://github.com/chakronwork)
