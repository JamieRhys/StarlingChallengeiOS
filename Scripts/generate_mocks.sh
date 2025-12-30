#!/bin/bash

set -e

MODULE_NAME="$1"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="${SRCROOT}"
CUCKOONATOR="${SCRIPT_DIR}/../bin/cuckoonator"

# ---- Remove this section when finished
echo "🔍 Project root: ${PROJECT_ROOT}"
echo "Script Dir: ${SCRIPT_DIR}"
echo "📦 Module: ${MODULE_NAME}"
# --------------------------------------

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

"$CUCKOONATOR" --configuration "${PROJECT_DIR}/Tests/Cuckoofile.toml" --verbose || {
    echo "Failed to generate mocks"
    exit 1
}

echo "Generation complete"

