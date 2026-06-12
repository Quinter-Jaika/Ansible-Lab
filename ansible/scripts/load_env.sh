#!/bin/bash
# Script to load environment variables from .env file

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/../.env"

if [ -f "$ENV_FILE" ]; then
    echo "Loading environment variables from $ENV_FILE"
    set -a
    source "$ENV_FILE"
    set +a
    echo "Environment variables loaded successfully!"
    echo "NXOS_USERNAME: $NXOS_USERNAME"
    echo "NXOS_HOST: $NXOS_HOST"
else
    echo "Error: .env file not found at $ENV_FILE"
    echo "Please copy .env.example to .env and configure your credentials"
    exit 1
fi
