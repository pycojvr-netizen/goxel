FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        build-essential \
        scons \
        pkg-config \
        libglfw3-dev \
        libgtk-3-dev \
        libpng-dev \
        libgl1-mesa-dev \
        libgl1-mesa-dri \
        libglx-mesa0 \
        mesa-utils \
        x11-utils \
        util-linux \
    && rm -rf /var/lib/apt/lists/*
