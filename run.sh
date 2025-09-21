#!/usr/bin/env bash
set -euo pipefail

INSTANCE_NAME="${1:-odoo-one}"
ODOO_PORT="${2:-10017}"
LONGPOLLING_PORT="${3:-20017}"

echo "Creating instance: $INSTANCE_NAME (web:${ODOO_PORT}, longpoll:${LONGPOLLING_PORT})"

# copy skeleton into new folder
if [ -d "$INSTANCE_NAME" ]; then
  echo "Folder '$INSTANCE_NAME' already exists."; exit 1
fi

mkdir -p "$INSTANCE_NAME"
cp -r .gitignore docker-compose.yml etc addons postgresql scripts "$INSTANCE_NAME"/
cp .env "$INSTANCE_NAME"/.env

# tweak .env
sed -i "s/^INSTANCE_NAME=.*/INSTANCE_NAME=${INSTANCE_NAME}/" "$INSTANCE_NAME/.env"
sed -i "s/^ODOO_PORT=.*/ODOO_PORT=${ODOO_PORT}/" "$INSTANCE_NAME/.env"
sed -i "s/^LONGPOLLING_PORT=.*/LONGPOLLING_PORT=${LONGPOLLING_PORT}/" "$INSTANCE_NAME/.env"

echo "Done. Next:"
echo "  cd ${INSTANCE_NAME}"
echo "  docker compose --env-file .env up -d"