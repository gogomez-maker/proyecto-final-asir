# Despliegue paso a paso

Esta guía explica cómo poner en marcha el script desde cero. Cualquiera debería poder seguirla sin ayuda.

## Requisitos previos

- Una máquina con **Ubuntu Server 24.04** (en mi caso, una VM de VMware Workstation).
- Un usuario con permisos de `sudo`.
- Conexión a Internet en la VM (para descargar el repositorio).

```mermaid
flowchart LR
    A[1. Actualizar sistema] --> B[2. Instalar git]
    B --> C[3. Clonar repositorio]
    C --> D[4. Dar permisos al script]
    D --> E[5. Ejecutar y comprobar]
```

## 1. Actualizar el sistema

```bash
sudo apt update && sudo apt upgrade -y
```

## 2. Instalar git

En Ubuntu Server suele venir instalado. Para comprobarlo:

```bash
git --version
```

Si no aparece la versión:

```bash
sudo apt install git -y
```

## 3. Descargar (clonar) el repositorio

```bash
cd ~
git clone https://github.com/gogomez-maker/proyecto-final-asir.git
cd proyecto-final-asir
```

## 4. Dar permiso de ejecución al script

```bash
chmod +x scripts/crear_usuario.sh
```

## 5. Ejecutarlo

```bash
sudo ./scripts/crear_usuario.sh ana alumnos
```

Salida esperada:

```text
Grupo 'alumnos' creado.
------------------------------------------------
Usuario 'ana' creado correctamente.
Grupo:               alumnos
Carpeta personal:    /home/ana
Contraseña temporal: Cambiame.123
Tendrá que cambiarla la primera vez que entre.
------------------------------------------------
```

## 6. Comprobar que ha funcionado

```bash
id ana                 # muestra sus grupos
ls -ld /home/ana       # comprueba la carpeta personal
sudo chage -l ana      # debe decir "password must be changed"
```

## Variables que se pueden cambiar

| Variable | Dónde | Valor por defecto |
|---|---|---|
| `PASS_TEMPORAL` | Principio de `scripts/crear_usuario.sh` | `Cambiame.123` |

## Deshacer (borrar el usuario de prueba)

```bash
sudo userdel -r ana
sudo groupdel alumnos
```
