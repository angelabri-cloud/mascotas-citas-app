#!/usr/bin/env bash
# Instala nginx + frontend en las instancias "App" (Amazon Linux 2023). Ejecutar con sudo desde app/.
# Uso: sudo SERVICE_URL=http://10.100.3.x ./install.sh   (URL del servicio de citas, sin "/" final)
set -euo pipefail
: "${SERVICE_URL:?Defina SERVICE_URL, ej. http://10.100.3.10}"

dnf install -y nginx gettext
mkdir -p /usr/share/nginx/citas
cp index.html /usr/share/nginx/citas/
SERVICE_URL="$SERVICE_URL" envsubst '${SERVICE_URL}' < nginx-app.conf.template > /etc/nginx/conf.d/citas.conf
rm -f /etc/nginx/conf.d/default.conf
nginx -t
systemctl enable --now nginx
systemctl reload nginx
echo "App lista en http://localhost/"
