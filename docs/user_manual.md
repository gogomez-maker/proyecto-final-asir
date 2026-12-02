# Manual de usuario

## Cómo se usa

```bash
sudo ./scripts/crear_usuario.sh <usuario> <grupo>
```

| Parámetro | Qué es | Ejemplo |
|---|---|---|
| `usuario` | Nombre del usuario nuevo (minúsculas, sin espacios) | `ana` |
| `grupo` | Grupo al que se añade. Si no existe, se crea | `alumnos` |

## Primer inicio de sesión del usuario nuevo

1. El usuario entra con su nombre y la contraseña temporal `Cambiame.123`:

   ```bash
   su - ana
   ```

2. Linux le avisa de que tiene que cambiar la contraseña. Escribe primero la temporal y luego dos veces la nueva.
3. A partir de ahí ya entra con su contraseña propia.

```mermaid
sequenceDiagram
    actor Admin
    participant Servidor as Ubuntu Server
    actor Ana
    Admin->>Servidor: sudo ./crear_usuario.sh ana alumnos
    Servidor-->>Admin: Usuario creado (contraseña temporal)
    Admin->>Ana: Le da su usuario y la contraseña temporal
    Ana->>Servidor: Inicia sesión
    Servidor-->>Ana: Obliga a cambiar la contraseña
    Ana->>Servidor: Pone su contraseña nueva
```

## Comandos útiles relacionados

```bash
cat /etc/passwd | grep ana     # ver la línea del usuario
getent group alumnos           # ver quién está en el grupo
sudo passwd ana                # cambiar la contraseña a mano
sudo usermod -aG sudo ana      # darle permisos de administrador
sudo userdel -r ana            # borrar el usuario y su carpeta
```

## Problemas frecuentes (troubleshooting)

| Mensaje / problema | Causa | Solución |
|---|---|---|
| `ERROR: este script hay que ejecutarlo con sudo.` | Lo he lanzado sin `sudo` | Volver a lanzarlo con `sudo` delante |
| `Uso: sudo ./crear_usuario.sh <usuario> <grupo>` | Faltan o sobran parámetros | Poner exactamente usuario y grupo |
| `ERROR: el usuario 'ana' ya existe.` | Ese nombre ya está en uso | Usar otro nombre o borrarlo con `sudo userdel -r ana` |
| `Permission denied` al ejecutar | El script no tiene permiso de ejecución | `chmod +x scripts/crear_usuario.sh` |
| `useradd: invalid user name` | Nombre con mayúsculas, espacios o símbolos | Usar solo minúsculas y números |
| `/bin/bash^M: bad interpreter` | El archivo se editó en Windows y tiene saltos de línea de Windows | `sed -i 's/\r$//' scripts/crear_usuario.sh` |
