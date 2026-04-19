#!/bin/bash
# Hook: Validate deployment manifests

echo "Validating deployment manifests..."

# Validate Docker Compose
if [ -f "docker-compose.yml" ]; then
    echo "Checking docker-compose.yml..."
    docker-compose config > /dev/null 2>&1
    if [ $? -ne 0 ]; then
        echo "ERROR: docker-compose.yml is invalid"
        exit 1
    fi
    echo "docker-compose.yml: OK"
fi

# Validate Kubernetes manifests
if [ -d "k8s" ]; then
    echo "Checking Kubernetes manifests..."
    for file in k8s/*.yaml; do
        if [ -f "$file" ]; then
            echo "  Checking $file..."
            # Basic YAML syntax check
            if ! python3 -c "import yaml; yaml.safe_load(open('$file'))" 2>/dev/null; then
                echo "ERROR: Invalid YAML in $file"
                exit 1
            fi
        fi
    done
    echo "Kubernetes manifests: OK"
fi

echo "All validations passed"