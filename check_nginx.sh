#!/bin/bash

echo "=== Vérification du service nginx ==="
if ! command -v nginx >/dev/null 2>&1; then
    echo "ERREUR : nginx n'est pas installé."
    exit 1
fi
systemctl status nginx | grep -E "Active|running|failed"

echo "=== Ports HTTP en écoute ==="
ss -tlnp | grep -E ':(80|443) '
