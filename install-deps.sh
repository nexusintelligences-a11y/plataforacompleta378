#!/bin/bash
set -e

echo "Installing dependencies for Replit environment..."
echo "Using --legacy-peer-deps to handle date-fns peer dependency conflict"

npm install --legacy-peer-deps --no-audit --no-fund

echo "Dependencies installed successfully!"
ls -ld node_modules && echo "node_modules created"
