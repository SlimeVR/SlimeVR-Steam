#!/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ARCH="$(uname -m)"

export JAVA_HOME="${SCRIPT_DIR}/jre"
export LD_LIBRARY_PATH="${SCRIPT_DIR}/lib${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"

ELECTRON_FLAGS=(--no-sandbox)
# Only enable Vulkan on Frame, GPU drivers have artifacts on EGL
# We don't want to enable this for desktop Linux since the Wayland
# ozone platform is not compatible with Vulkan.
# It's safe for Frame since the GUI runs under gamescope, where
# $XDG_SESSION_TYPE is x11.
if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
  ELECTRON_FLAGS+=(--enable-features=Vulkan)
fi

exec "${SCRIPT_DIR}/slimevr" "${ELECTRON_FLAGS[@]}" -- --steam "$@"
