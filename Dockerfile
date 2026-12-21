FROM ubuntu:22.04

# Build dependencies for MAVSDK (C++ project).
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    build-essential cmake git python3 \
    libcurl4-openssl-dev libssl-dev && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY . /src
RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=Release && \
    cmake --build build --parallel
CMD ["/bin/bash"]
