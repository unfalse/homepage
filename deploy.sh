#!/usr/bin/env bash
set -euo pipefail

# Deploy the latest branch to the production server.
# Runs the pull remotely over a single SSH session.
# Config is read from a .env file next to this script (see .env.example).

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load variables from .env if it exists (exported so they're available below).
if [ -f "${SCRIPT_DIR}/.env" ]; then
    set -a
    # shellcheck disable=SC1091
    . "${SCRIPT_DIR}/.env"
    set +a
fi

# Defaults — overridden by .env or by variables already in the environment.
HOST="${HOST:-homepagedo}"
REMOTE_DIR="${REMOTE_DIR:-/var/www/unfalsecoding.net/}"
BRANCH="${BRANCH:-main}"

echo "Deploying to ${HOST}:${REMOTE_DIR} (branch ${BRANCH})..."

ssh "$HOST" "cd ${REMOTE_DIR} && git pull origin ${BRANCH}"

echo "Done."
