# Arquitectura

## Esquema del entorno

Trabajo con un PC con Windows 11 donde tengo instalado VMware Workstation. Dentro hay una máquina virtual con Ubuntu Server 24.04, que es donde se ejecuta el script.

```mermaid
flowchart LR
    A["PC anfitrión<br/>Windows 11"] --> B["VMware Workstation"]
    B --> C["VM Ubuntu Server 24.04"]
    C --> D["scripts/crear_usuario.sh"]
    D --> E["/etc/passwd<br/>/etc/shadow<br/>/etc/group"]
    D --> F["/home/usuario"]
```

## Qué hace el script por dentro

```mermaid
flowchart TD
    A([Inicio]) --> B{¿Se ejecuta con sudo?}
    B -- No --> X1[Error y salir]
    B -- Sí --> C{¿Hay 2 parámetros?<br/>usuario y grupo}
    C -- No --> X2[Muestra el uso y salir]
    C -- Sí --> D{¿El usuario ya existe?}
    D -- Sí --> X3[Error y salir]
    D -- No --> E{¿Existe el grupo?}
    E -- No --> F[groupadd grupo]
    E -- Sí --> G
    F --> G[useradd -m -s /bin/bash -G grupo usuario]
    G --> H[chpasswd: contraseña temporal]
    H --> I[chage -d 0: cambiar en el primer login]
    I --> J([Usuario creado])
```

## Modelo de datos (dónde guarda Linux cada cosa)

| Archivo | Qué guarda |
|---|---|
| `/etc/passwd` | Nombre de usuario, UID, carpeta personal y shell |
| `/etc/shadow` | Contraseña cifrada y fechas de caducidad |
| `/etc/group` | Grupos y qué usuarios pertenecen a cada uno |
| `/home/usuario` | Carpeta personal del usuario |

```mermaid
erDiagram
    USUARIO }o--o{ GRUPO : "pertenece a"
    USUARIO ||--|| CARPETA_HOME : "tiene"
    USUARIO ||--|| CONTRASENA : "tiene"
```
