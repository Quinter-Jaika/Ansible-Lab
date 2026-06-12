#!/bin/bash
# Wrapper script to run ansible-playbook with .env variables

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"

# Load environment variables
if [ -f "$ENV_FILE" ]; then
    set -a
    source "$ENV_FILE"
    set +a
else
    echo "Warning: .env file not found. Using existing environment variables."
fi

# Run ansible-playbook with all arguments
ansible-playbook "$@"
