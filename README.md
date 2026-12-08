# 🔌 Arch USB Manager

Herramienta en Bash para **Arch Linux** que detecta discos y memorias USB, instala automáticamente las utilidades de sistema de archivos necesarias, repara errores habituales (como el *dirty bit* de Windows en particiones NTFS) y monta cada partición en `/mnt/usb/<Etiqueta_Del_Disco>` con permisos completos para el usuario actual.

## ✨ Características

- **Autoinstalación de dependencias:** Verifica e instala vía `pacman` las herramientas necesarias (`ntfsprogs`, `ntfs-3g`, `exfatprogs`, `dosfstools`, `e2fsprogs`).
- **Reparación segura:** Limpia inconsistencias (`ntfsfix -d`, `fsck.exfat`, `fsck.vfat`, `e2fsck`) únicamente en particiones desmontadas.
- **Montaje por etiqueta:** Crea puntos de montaje legibles usando el `LABEL` del disco (ej. `/mnt/usb/Seagate_Basic`).
- **Permisos de usuario:** Asigna automáticamente `uid` y `gid` del usuario real que invocó `sudo`.
- **Desmontaje limpio:** Sincroniza caché en disco (`sync`), desmonta y elimina directorios vacíos en `/mnt/usb`.

## 🚀 Instalación

```bash
git clone https://github.com
cd arch-usb-manager
chmod +x install.sh usb-manager
sudo ./install.sh
```

## 🛠️ Uso

| Comando | Acción |
| :--- | :--- |
| `sudo usb-manager` | Instala herramientas faltantes, repara y monta todos los USB en `/mnt/usb/<Etiqueta>` |
| `sudo usb-manager -u` | Sincroniza, desmonta todas las unidades y limpia carpetas vacías |
| `sudo usb-manager -r` | Solo analiza y repara las particiones USB desmontadas (sin montar) |
| `usb-manager -l` | Lista los dispositivos USB conectados y su estado |
| `usb-manager -h` | Muestra el menú de ayuda |

## 📄 Licencia

Distribuido bajo la licencia MIT. Consulta el archivo `LICENSE` para más información.
