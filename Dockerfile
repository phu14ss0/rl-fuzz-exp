FROM ubuntu:22.04

ENV DEBIAN_FRONTEND="noninteractive"

RUN sed -i 's|http://archive.ubuntu.com/ubuntu|http://mirror.kakao.com/ubuntu|g' /etc/apt/sources.list && \
    sed -i 's|http://security.ubuntu.com/ubuntu|http://mirror.kakao.com/ubuntu|g' /etc/apt/sources.list

# LLVM repo 추가에 필요한 최소 패키지 설치
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates wget gnupg lsb-release software-properties-common \
 && rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get install -yy libc6-dev binutils libgcc-9-dev libncurses5 \
      wget apt-transport-https git unzip curl texinfo \
      build-essential libtool libtool-bin gdb cmake pkg-config \
      automake autoconf bison flex \
      python3 python3-dev python3-pip sudo vim bc libfreetype6-dev \
      clang-12 llvm-12-dev llvm-12-tools \
      ninja-build libz3-dev zlib1g-dev libacl1-dev \
      libpcap-dev libboost-all-dev libeigen3-dev swig libjpeg-dev \
      liblzma-dev gcc-multilib g++-multilib pkg-config


RUN ln -s /usr/bin/clang-12 /usr/bin/clang
RUN ln -s /usr/bin/clang++-12 /usr/bin/clang++
RUN ln -s /usr/bin/llvm-config-12 /usr/bin/llvm-config


# Start the setup of benchmark and fuzzers
RUN mkdir /workspace /fuzzer /benchmark /build_output
WORKDIR /workspace

COPY docker-setup/download_benchmark.sh ./
RUN ./download_benchmark.sh && rm -f download_benchmark.sh
COPY docker-setup/benchmark-script ./
COPY docker-setup/harness /workspace/harness

COPY docker-setup/AFL ./AFL
COPY docker-setup/setup_afl.sh ./
RUN ./setup_afl.sh && rm -f setup_afl.sh
COPY docker-setup/build_with_afl.sh ./
RUN ./build_with_afl.sh && rm -f build_with_afl.sh
