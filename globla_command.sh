#!/bin/bash

#• usb → Detecta, limpia estado dirty si hace falta y monta todos tus USB en /mnt/usb/<Etiqueta>.
#• usb -u → Sincroniza datos, desmonta todo con seguridad y limpia los puntos de montaje vacíos.
sudo mv montar_usb.sh /usr/local/bin/usb
sudo chmod +x /usr/local/bin/usb
