# Dev Container image for Godot 4.x development tooling.
#
# Bundles the Godot headless/server binary itself (unlike Unreal Engine,
# Godot is small enough and freely redistributable to just vendor it) so
# `just build::*`/`just test::gdscript` work out of the box in the
# container — no separate licensed-engine install step required.
#
# What this image gives you out of the box:
#   - godot4 (headless export/PCK build), for CI-equivalent local runs
#   - gdtoolkit (gdformat/gdlint) for GDScript formatting/linting
#   - clang / clang-format + CMake + Ninja, for the optional core/src/ GDExtension
#   - git, just, pre-commit, Python

FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ARG GODOT_VERSION=4.3
ARG GODOT_VERSION_STABLE=4.3-stable

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    unzip \
    git \
    build-essential \
    clang \
    clang-format \
    clang-tidy \
    lldb \
    cmake \
    ninja-build \
    pkg-config \
    python3 \
    python3-pip \
    python3-venv \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Godot headless export binary — used for headless import/export/run, not
# for interactive editing (there is no display in the container).
RUN curl -sSL -o /tmp/godot.zip \
      "https://github.com/godotengine/godot/releases/download/${GODOT_VERSION_STABLE}/Godot_v${GODOT_VERSION_STABLE}_linux.x86_64.zip" \
    && unzip -q /tmp/godot.zip -d /opt/godot \
    && mv /opt/godot/Godot_v${GODOT_VERSION_STABLE}_linux.x86_64 /usr/local/bin/godot4 \
    && chmod +x /usr/local/bin/godot4 \
    && rm -rf /tmp/godot.zip /opt/godot

# just (task runner) + pre-commit + gdtoolkit (gdformat/gdlint)
RUN curl --proto '=https' --tlsv1.2 -sSf https://github.com/casey/just/releases/latest/download/just-installer.sh | bash -s -- --to /usr/local/bin \
    && pip3 install --no-cache-dir --break-system-packages pre-commit ruff "gdtoolkit==4.*"

RUN useradd -m -s /bin/bash vscode
USER vscode
WORKDIR /workspace

CMD ["/bin/bash"]
