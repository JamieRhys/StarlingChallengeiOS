#!/bin/bash

set -e

MODULE_NAME="$1"
CONFIG_SUBPATH="$2"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="${PROJECT_DIR}"
CUCKOONATOR="${SCRIPT_DIR}/../bin/cuckoonator"
CUCKOO_CONFIG_PATH="${PROJECT_DIR}${CONFIG_SUBPATH}/Test/Cuckoofile.toml"

echo "Project root: ${PROJECT_ROOT}"
echo "Script Dir: ${SCRIPT_DIR}"
echo "Module: ${MODULE_NAME}"
echo "Cuckoo Config Path: ${CUCKOO_CONFIG_PATH}"
echo "CONFIG_SUBPATH: ${CONFIG_SUBPATH}"

echo "Checking if Cockoonator exists..."

if [ -x "${CUCKOONATOR}" ]; then
    echo "Cuckoonator found"
else
    echo "Cuckoonator not found. Fetching..."
    mkdir ${SCRIPT_DIR}/../bin
    curl -L -o ${CUCKOONATOR} https://github.com/Brightify/Cuckoo/releases/download/2.2.0/cuckoonator
    chmod +x ${CUCKOONATOR}
fi

echo "Generating mocks for ${MODULE_NAME}"

"$CUCKOONATOR" --configuration "${CUCKOO_CONFIG_PATH}" --verbose || {
    echo "Failed to generate mocks"
    exit 1
}

echo "Generation complete"

