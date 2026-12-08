#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "❌ Ejecuta el instalador con sudo: sudo ./install.sh"
    exit 1
fi

echo "📦 Instalando usb-manager en /usr/local/bin/usb-manager..."
cp usb-manager /usr/local/bin/usb-manager
chmod +x /usr/local/bin/usb-manager

echo "✅ Instalación completada."
echo "👉 Ya puedes ejecutar 'sudo usb-manager' desde cualquier directorio."
