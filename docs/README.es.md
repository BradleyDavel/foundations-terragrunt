<p align="center">
  <img src="assets/foundations-brick.webp" width="148" alt="Foundations">
</p>

<h1 align="center">FOUNDATIONS · Terragrunt</h1>

<p align="center">Infraestructura reutilizable para AWS, Azure, Google Cloud y Oracle Cloud.</p>

<p align="center">
  <a href="../README.md#set-up-the-repository"><img src="https://img.shields.io/badge/IaC-Terragrunt-5730bd?style=flat-square" alt="Infrastructure as code · Terragrunt"></a>
  <a href="../LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT license"></a>
</p>

<p align="center">
  <a href="../README.md">English</a> &nbsp;·&nbsp; <strong>Español</strong> &nbsp;·&nbsp; <a href="README.fr.md">Français</a> &nbsp;·&nbsp; <a href="README.pt-BR.md">Português (Brasil)</a> &nbsp;·&nbsp; <a href="README.zh-CN.md">简体中文</a>
</p>

## Primeros pasos

Ejecuta el script correspondiente desde la raíz del repositorio con tu cuenta habitual.

**macOS o Linux**

~~~bash
bash setup/scripts/setup-tools.sh
~~~

**Windows 10/11 con PowerShell 5.1 o posterior**

~~~powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\setup\scripts\setup-tools.ps1
~~~

El script instala Terraform, Terragrunt y las CLI de los cuatro proveedores. Solicita un nombre de producto y actualiza las rutas de dependencias. Terraform debe ser compatible con `>= 1.12.2, < 2.0`.

## Antes de planificar

1. Autentícate con las identidades de nube de tu organización.
2. Reemplaza los identificadores de cuentas, suscripciones, proyectos o tenencias. Ajusta también el almacenamiento de estado y la VPN.
3. Selecciona las unidades por cuenta, región, producto y entorno dentro de [`terragrunt/`](../terragrunt). Los módulos reutilizables viven en [`terraform/modules/`](../terraform/modules).
4. Revisa las [entradas de despliegue](../README.md#deployment-inputs). Las unidades del catálogo con `inputs = {}` requieren configuración antes de usarse.

Consulta el [almacenamiento de estado](../README.md#terraform-state-storage) y la [base de red](../README.md#networking-baseline) antes de inicializar Terragrunt.

[Documentación completa en inglés](../README.md)

## Contribuir

Las contribuciones son bienvenidas. Describe el cambio y cómo lo comprobaste. [Abrir una solicitud de cambios](https://github.com/BradleyDavel/foundations-terragrunt/pulls).
