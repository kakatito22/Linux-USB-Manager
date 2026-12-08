#!/bin/bash

# Base donde se crearán las carpetas de montaje
BASE_MOUNT="/mnt/usb"

# Obtener el UID y GID del usuario real (incluso si se ejecuta con sudo)
REAL_UID=${SUDO_UID:-$(id -u)}
REAL_GID=${SUDO_GID:-$(id -g)}

# 1. Buscar discos conectados por USB (sdb, sdc...)
discos_usb=($(lsblk -d -n -o NAME,TRAN | awk '$2=="usb" {print $1}'))

if [ ${#discos_usb[@]} -eq 0 ]; then
    echo "❌ No se encontraron discos USB conectados."
    exit 0
fi
""

echo "🎯 Se encontraron ${#discos_usb[@]} disco(s) USB."
echo "--------------------------------------"

# 2. Recorrer cada disco encontrado
for disco in "${discos_usb[@]}"; do
    echo "🔎 Analizando /dev/$disco..."

    # Obtener lista limpia (-r -n) de particiones (ej. sdb1)
    particiones=($(lsblk -r -n -o NAME,TYPE "/dev/$disco" | awk '$2=="part" {print $1}'))

    if [ ${#particiones[@]} -eq 0 ]; then
        echo "⚠️  /dev/$disco no tiene particiones."
        continue
    fi

    # 3. Procesar cada partición
    for part in "${particiones[@]}"; do
        dev_path="/dev/$part"
        punto_montaje=$(lsblk -r -n -o MOUNTPOINT "$dev_path")

        # Si ya está montada, avisar y pasar a la siguiente
        if [ -n "$punto_montaje" ]; then
            echo "✅ $dev_path ya está montada en: $punto_montaje"
            continue
        fi

        # Detectar el sistema de archivos y la etiqueta del disco
        fstype=$(lsblk -r -n -o FSTYPE "$dev_path")
        etiqueta=$(lsblk -n -o LABEL "$dev_path" | tr ' ' '_' | tr -d '/')

        # Usar la etiqueta si existe; si está vacía, usar el nombre de partición (ej. sdb1)
        nombre_carpeta="${etiqueta:-$part}"
        destino="$BASE_MOUNT/$nombre_carpeta"

        # Evitar colisiones si ya existe otra carpeta con el mismo nombre ocupada
        if mountpoint -q "$destino" 2>/dev/null; then
            destino="${destino}_${part}"
        fi

        echo "📦 Procesando $dev_path (Etiqueta: '${etiqueta:-Sin etiqueta}', Formato: ${fstype:-desconocido})..."
        sudo mkdir -p "$destino"

        if [ "$fstype" == "ntfs" ]; then
            # Quitar marca "dirty" si existe ntfsfix instalado
            if command -v ntfsfix >/dev/null 2>&1; then
                echo "🛠️  Ejecutando ntfsfix en $dev_path..."
                sudo ntfsfix -d "$dev_path" >/dev/null
            fi
            sudo mount -o "uid=$REAL_UID,gid=$REAL_GID" "$dev_path" "$destino"
        elif [[ "$fstype" == "exfat" || "$fstype" == "vfat" ]]; then
            sudo mount -o "uid=$REAL_UID,gid=$REAL_GID" "$dev_path" "$destino"
        else
            sudo mount "$dev_path" "$destino"
        fi

        # Comprobar si el montaje tuvo éxito
        if [ $? -eq 0 ]; then
            echo "🎉 Montado correctamente en: $destino"
        else
            echo "❌ Error al montar $dev_path"
            sudo rmdir "$destino" 2>/dev/null
        fi
    done
    echo "--------------------------------------"
done
#!/bin/bash

# Base donde se crearán las carpetas de montaje
BASE_MOUNT="/mnt/usb"

# Obtener el UID y GID del usuario real (incluso si se ejecuta con sudo)
REAL_UID=${SUDO_UID:-$(id -u)}
REAL_GID=${SUDO_GID:-$(id -g)}

# 1. Buscar discos conectados por USB (sdb, sdc...)
discos_usb=($(lsblk -d -n -o NAME,TRAN | awk '$2=="usb" {print $1}'))

if [ ${#discos_usb[@]} -eq 0 ]; then
    echo "❌ No se encontraron discos USB conectados."
    exit 0
fi

echo "🎯 Se encontraron ${#discos_usb[@]} disco(s) USB."
echo "--------------------------------------"

# 2. Recorrer cada disco encontrado
for disco in "${discos_usb[@]}"; do
    echo "🔎 Analizando /dev/$disco..."

    # Obtener lista limpia (-r -n) de particiones (ej. sdb1)
    particiones=($(lsblk -r -n -o NAME,TYPE "/dev/$disco" | awk '$2=="part" {print $1}'))

    if [ ${#particiones[@]} -eq 0 ]; then
        echo "⚠️  /dev/$disco no tiene particiones."
        continue
    fi

    # 3. Procesar cada partición
    for part in "${particiones[@]}"; do
        dev_path="/dev/$part"
        punto_montaje=$(lsblk -r -n -o MOUNTPOINT "$dev_path")

        # Si ya está montada, avisar y pasar a la siguiente
        if [ -n "$punto_montaje" ]; then
            echo "✅ $dev_path ya está montada en: $punto_montaje"
            continue
        fi

        # Detectar el sistema de archivos y la etiqueta del disco
        fstype=$(lsblk -r -n -o FSTYPE "$dev_path")
        etiqueta=$(lsblk -n -o LABEL "$dev_path" | tr ' ' '_' | tr -d '/')

        # Usar la etiqueta si existe; si está vacía, usar el nombre de partición (ej. sdb1)
        nombre_carpeta="${etiqueta:-$part}"
        destino="$BASE_MOUNT/$nombre_carpeta"

        # Evitar colisiones si ya existe otra carpeta con el mismo nombre ocupada
        if mountpoint -q "$destino" 2>/dev/null; then
            destino="${destino}_${part}"
        fi

        echo "📦 Procesando $dev_path (Etiqueta: '${etiqueta:-Sin etiqueta}', Formato: ${fstype:-desconocido})..."
        sudo mkdir -p "$destino"

        if [ "$fstype" == "ntfs" ]; then
            # Quitar marca "dirty" si existe ntfsfix instalado
            if command -v ntfsfix >/dev/null 2>&1; then
                echo "🛠️  Ejecutando ntfsfix en $dev_path..."
                sudo ntfsfix -d "$dev_path" >/dev/null
            fi
            sudo mount -o "uid=$REAL_UID,gid=$REAL_GID" "$dev_path" "$destino"
        elif [[ "$fstype" == "exfat" || "$fstype" == "vfat" ]]; then
            sudo mount -o "uid=$REAL_UID,gid=$REAL_GID" "$dev_path" "$destino"
        else
            sudo mount "$dev_path" "$destino"
        fi

        # Comprobar si el montaje tuvo éxito
        if [ $? -eq 0 ]; then
            echo "🎉 Montado correctamente en: $destino"
        else
            echo "❌ Error al montar $dev_path"
            sudo rmdir "$destino" 2>/dev/null
        fi
    done
    echo "--------------------------------------"
done
