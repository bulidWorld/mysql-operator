#!/bin/bash
# Copyright (c) 2023, 2026, Oracle and/or its affiliates.
#
# Licensed under the Universal Permissive License v 1.0 as shown at https://oss.oracle.com/licenses/upl/
#

# Usage: ./build_deps.sh [amd64|arm64] [dependency-image-repository]
# Example: ./build_deps.sh arm64 registry.example/mysql/mysql-operator-python-deps

set -euo pipefail

PYTHON_VERSION=3.13.12
ARCH=${1:-amd64}
IMAGE_REPOSITORY=${2:-mysql/mysql-operator-python-deps}

if [[ ! "$ARCH" =~ ^(amd64|arm64)$ ]]; then
  echo "Error: Invalid architecture '$ARCH' (expected amd64 or arm64)." >&2
  exit 1
fi

docker build \
  --platform "linux/${ARCH}" \
  -f docker-deps/Dockerfile \
  -t "${IMAGE_REPOSITORY}:${PYTHON_VERSION}-${ARCH}" \
  docker-deps
