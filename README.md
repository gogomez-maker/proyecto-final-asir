# Gestión básica de usuarios en Linux desde consola

**Autor:** Joaquin Gomez Acedo · 2º CFGS ASIR · Curso 2026-27

## ¿Qué es este proyecto?

Es una guía y un pequeño script en Bash, `crear_usuario.sh`, para dar de alta usuarios en **Ubuntu Server 24.04** desde la consola. El script:

1. Crea el usuario con su carpeta personal (`/home/usuario`).
2. Lo mete en un grupo (si el grupo no existe, lo crea).
3. Le pone una contraseña temporal.
4. Le obliga a cambiarla la primera vez que entra.

Lo he elegido porque es una tarea que cualquier administrador de sistemas hace a diario y es fácil de documentar para que otra persona la repita sin ayuda.

## Tecnologías usadas

| Tecnología | Para qué la uso |
|---|---|
| Ubuntu Server 24.04 LTS | Sistema donde se crean los usuarios |
| VMware Workstation | Máquina virtual donde está el servidor |
| Bash | Lenguaje del script |
| `useradd`, `groupadd`, `chpasswd`, `chage` | Comandos de Linux para gestionar usuarios |
| Markdown + Mermaid | Documentación y diagramas (Docs as Code) |

## Uso rápido

```bash
sudo ./scripts/crear_usuario.sh ana alumnos
```

## Estructura del repositorio

```text
proyecto-final-asir/
├── README.md              ← esta portada
├── scripts/
│   └── crear_usuario.sh   ← el script
└── docs/
    ├── architecture.md    ← cómo está montado (diagramas)
    ├── deployment.md      ← cómo instalarlo paso a paso
    └── user_manual.md     ← cómo usarlo y solucionar problemas
```

## Documentación completa

- [Arquitectura](docs/architecture.md)
- [Despliegue paso a paso](docs/deployment.md)
- [Manual de usuario y problemas frecuentes](docs/user_manual.md)
