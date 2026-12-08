# 🔌 Linux USB Manager

Herramienta en Bash para **Arch Linux, Ubuntu, Debian y derivadas** que detecta discos y memorias USB, instala automáticamente las utilidades de sistema de archivos necesarias, repara errores habituales (como el *dirty bit* de Windows en particiones NTFS) y monta cada partición en `/mnt/usb/<Etiqueta_Del_Disco>` con permisos completos para el usuario actual.

## ✨ Características

- **Soporte multi-distro automático:** Detecta si estás en **Arch Linux** (`pacman`) o **Debian/Ubuntu/Mint** (`apt`) e instala las herramientas que falten.
- **Reparación segura:** Limpia inconsistencias (`ntfsfix -d`, `fsck.exfat`, `fsck.vfat`, `e2fsck`) únicamente en particiones desmontadas.
- **Montaje por etiqueta:** Crea puntos de montaje legibles usando el `LABEL` del disco (ej. `/mnt/usb/Seagate_Basic`).
- **Permisos de usuario:** Asigna automáticamente `uid` y `gid` del usuario real que invocó `sudo`.
- **Desmontaje limpio:** Sincroniza caché en disco (`sync`), desmonta y elimina directorios vacíos en `/mnt/usb`.

## 📦 Dependencias gestionadas automáticamente

| Sistema de archivos | Arch Linux (`pacman`) | Debian / Ubuntu (`apt`) |
| :--- | :--- | :--- |
| **NTFS** | `ntfsprogs`, `ntfs-3g` | `ntfs-3g` |
| **exFAT** | `exfatprogs` | `exfatprogs` |
| **FAT32 / vFAT** | `dosfstools` | `dosfstools` |
| **ext2 / ext3 / ext4** | `e2fsprogs` | `e2fsprogs` |

## 🚀 Instalación

```bash
git clone https://github.com
cd linux-usb-manager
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
