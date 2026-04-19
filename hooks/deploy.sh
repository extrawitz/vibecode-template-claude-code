#!/bin/bash
# Hook: Pre-deployment checks

echo "Running pre-deployment checks..."

# Check Docker is running
if ! command -v docker &> /dev/null; then
    echo "ERROR: Docker not found"
    exit 1
fi

# Check docker-compose
if ! command -v docker-compose &> /dev/null; then
    echo "WARNING: docker-compose not found, using docker compose"
fi

# Validate compose files
if [ -f "docker-compose.yml" ]; then
    echo "Validating docker-compose.yml..."
    docker-compose config > /dev/null
    if [ $? -ne 0 ]; then
        echo "ERROR: Invalid docker-compose.yml"
        exit 1
    fi
    echo "docker-compose.yml is valid"
fi

echo "Pre-deployment checks passed"