#!/bin/bash
# Reset the Spark Lab environment (preserves data/)
set -e

echo "Stopping containers..."
docker compose down

echo "Cleaning internal state..."
rm -rf .spark-lab/spark-master .spark-lab/spark-worker .spark-lab/spark-events

echo "Rebuilding devcontainer image..."
docker compose build devcontainer

echo "Reset complete. Reopen the folder in the devcontainer from VS Code."
