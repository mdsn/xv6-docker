#!/bin/bash
set -e

# if [ ! -x /opt/riscv/bin/riscv64-unknown-elf-gcc ]; then
#     echo "Toolchain not found -- building it"
#     cd /tmp
#     git clone https://github.com/riscv/riscv-gnu-toolchain
#     cd riscv-gnu-toolchain
#     ./configure --prefix=/opt/riscv
#     make -j$(nproc)
#     rm -fr /tmp/riscv-gnu-toolchain
#     echo "Toolchain built successfully"
# else
#     echo "Toolchain found -- skipping build"
# fi

exec "$@"
