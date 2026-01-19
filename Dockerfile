FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    autoconf \
    automake \
    autotools-dev \
    bc \
    binutils-riscv64-linux-gnu \
    bison \
    build-essential \
    curl \
    flex \
    gawk \
    git \
    gperf \
    libexpat-dev \
    libglib2.0-dev \
    libgmp-dev \
    libmpc-dev \
    libmpfr-dev \
    libtool \
    ninja-build \
    patchutils \
    python3 \
    python3-pip \
    python3-tomli \
    texinfo \
    vim \
    zlib1g-dev \
    && apt-get clean

# Create the directory where the volume will mount the toolchain
RUN mkdir -p /opt/riscv

# Add riscv to the PATH
ENV PATH="/opt/riscv/bin:${PATH}"

# Clone and build the toolchain
WORKDIR /tmp
RUN git clone https://github.com/riscv-collab/riscv-gnu-toolchain && \
    cd riscv-gnu-toolchain && \
    ./configure --prefix=/opt/riscv && \
    make -j $(nproc) && \
    rm -rf /tmp/riscv-gnu-toolchain

# Clone and build QEMU
RUN git clone https://github.com/qemu/qemu && \
    cd qemu && \
    git checkout v9.2.3 && \
    ./configure --target-list=riscv64-softmmu && \
    make -j $(nproc) && \
    make install

WORKDIR /xv6
