#!/bin/sh
set -e

echo "Running migrations..."
/app/bin/migrate

echo "Running seeds..."
/app/bin/seed

echo "Starting Phoenix server..."
exec /app/bin/server
