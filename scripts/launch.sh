#!/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export ELECTRON_OZONE_PLATFORM_HINT="auto"
export JAVA_HOME="${SCRIPT_DIR}/jre"
export LD_LIBRARY_PATH="${SCRIPT_DIR}/lib${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"

exec "${SCRIPT_DIR}/slimevr" --enable-features=Vulkan --no-sandbox -- --steam "$@"
