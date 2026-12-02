#!/bin/bash
# ------------------------------------------------------------
# crear_usuario.sh
# Da de alta un usuario en Ubuntu Server 24.04:
#   - le crea su carpeta personal (/home/usuario)
#   - lo mete en un grupo (si el grupo no existe, lo crea)
#   - le pone una contraseña temporal
#   - le obliga a cambiarla la primera vez que entra
#
# Uso:   sudo ./crear_usuario.sh <usuario> <grupo>
# Ejemplo: sudo ./crear_usuario.sh ana alumnos
# Autor: Joaquin Gomez Acedo
# ------------------------------------------------------------

# Contraseña temporal que se pone a todos los usuarios nuevos
PASS_TEMPORAL="Cambiame.123"

# 1. Comprobar que se ejecuta como root (con sudo)
if [ "$EUID" -ne 0 ]; then
    echo "ERROR: este script hay que ejecutarlo con sudo."
    exit 1
fi

# 2. Comprobar que nos pasan exactamente 2 parámetros
if [ $# -ne 2 ]; then
    echo "Uso: sudo $0 <usuario> <grupo>"
    exit 1
fi

USUARIO="$1"
GRUPO="$2"

# 3. Comprobar que el usuario no existe ya
if id "$USUARIO" &>/dev/null; then
    echo "ERROR: el usuario '$USUARIO' ya existe."
    exit 1
fi

# 4. Si el grupo no existe, se crea
if ! getent group "$GRUPO" >/dev/null; then
    groupadd "$GRUPO"
    echo "Grupo '$GRUPO' creado."
fi

# 5. Crear el usuario con carpeta personal, shell bash y el grupo
useradd -m -s /bin/bash -G "$GRUPO" "$USUARIO"

# 6. Poner la contraseña temporal
echo "$USUARIO:$PASS_TEMPORAL" | chpasswd

# 7. Obligar a cambiar la contraseña en el primer inicio de sesión
chage -d 0 "$USUARIO"

echo "------------------------------------------------"
echo "Usuario '$USUARIO' creado correctamente."
echo "Grupo:               $GRUPO"
echo "Carpeta personal:    /home/$USUARIO"
echo "Contraseña temporal: $PASS_TEMPORAL"
echo "Tendrá que cambiarla la primera vez que entre."
echo "------------------------------------------------"
