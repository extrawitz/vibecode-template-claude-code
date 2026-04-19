#!/bin/bash
# Hook: Security scan before deployment

echo "Running security scan..."

# Check for common security issues
echo "Checking for privileged containers..."
if grep -r "privileged: true" . 2>/dev/null; then
    echo "WARNING: Found privileged containers"
fi

echo "Checking for host network..."
if grep -r "network_mode: host" . 2>/dev/null; then
    echo "WARNING: Found host network mode"
fi

echo "Checking for hardcoded secrets..."
if grep -r "password:" . 2>/dev/null | grep -v "^\s*#" | grep -v ".env"; then
    echo "WARNING: Found potential hardcoded secrets"
fi

echo "Security scan complete"