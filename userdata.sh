#!/bin/bash
# User data para instancias App (Amazon Linux 2023). Definir SERVICE_URL antes de pegarlo en EC2.
set -euxo pipefail
exec > >(tee -a /var/log/citas-userdata.log) 2>&1

SERVICE_URL="http://10.100.3.10"   # <-- URL del servicio de citas (IP interna o balanceador)
REPO="https://github.com/angelabri-cloud/mascotas-citas-app.git"

dnf install -y git
rm -rf /opt/citas-app-src
git clone --depth 1 "$REPO" /opt/citas-app-src
cd /opt/citas-app-src
SERVICE_URL="$SERVICE_URL" ./install.sh
