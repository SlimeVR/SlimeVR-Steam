#!/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ARCH="$(uname -m)"
if [[ "${ARCH}" == "x86_64" ]]; then
    DIRNAME="x64"
elif [[ "${ARCH}" == "aarch64" || "${ARCH}" == "arm64" ]]; then
    DIRNAME="aarch64"
else
    echo "Error: Unsupported architecture '${ARCH}'" >&2
    exit 1
fi

export ELECTRON_OZONE_PLATFORM_HINT="auto"
export JAVA_HOME="${SCRIPT_DIR}/${DIRNAME}/jre"
export LD_LIBRARY_PATH="${SCRIPT_DIR}/${DIRNAME}/lib${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"

exec "${SCRIPT_DIR}/${DIRNAME}/slimevr" --enable-features=Vulkan --no-sandbox -- --steam "$@"
