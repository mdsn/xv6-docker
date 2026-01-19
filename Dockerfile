FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    autoconf \
    automake \
    autotools-dev \
    curl \
    python3 \
    python3-pip \
    python3-tomli \
    libmpc-dev \
    libmpfr-dev \
    libgmp-dev \
    gawk \
    build-essential \
    bison \
    flex \
    texinfo \
    gperf \
    libtool \
    patchutils \
    bc \
    zlib1g-dev \
    libexpat-dev \
    ninja-build \
    git \
    cmake \
    libglib2.0-dev \
    libslirp-dev \
    ca-certificates \
    vim \
    && apt-get clean

# Create the directory where the volume will mount the toolchain
RUN mkdir -p /opt/riscv

# Add riscv to the PATH
ENV PATH="/opt/riscv/bin:${PATH}"

# Clone and build the toolchain
WORKDIR /tmp
RUN #git config --global http.version HTTP/1.1 && \
    #git config --global http.postBuffer 524288000 && \
    git clone https://github.com/riscv-collab/riscv-gnu-toolchain && \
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

# RUN git clone https://github.com/mit-pdos/xv6-riscv && \
#     cd xv6-riscv && \
#     make

WORKDIR /xv6
