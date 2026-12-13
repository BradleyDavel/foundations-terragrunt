<p align="center">
  <img src="assets/foundations-brick.webp" width="148" alt="Foundations">
</p>

<h1 align="center">FOUNDATIONS · Terragrunt</h1>

<p align="center">Infraestrutura reutilizável para AWS, Azure, Google Cloud e Oracle Cloud.</p>

<p align="center">
  <a href="../README.md#set-up-the-repository"><img src="https://img.shields.io/badge/IaC-Terragrunt-5730bd?style=flat-square" alt="Infrastructure as code · Terragrunt"></a>
  <a href="../LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT license"></a>
</p>

<p align="center">
  <a href="../README.md">English</a> &nbsp;·&nbsp; <a href="README.es.md">Español</a> &nbsp;·&nbsp; <a href="README.fr.md">Français</a> &nbsp;·&nbsp; <strong>Português (Brasil)</strong> &nbsp;·&nbsp; <a href="README.zh-CN.md">简体中文</a>
</p>

## Primeiros passos

Na raiz do repositório, execute o script correspondente com sua conta habitual.

**macOS ou Linux**

~~~bash
bash setup/scripts/setup-tools.sh
~~~

**Windows 10/11 com PowerShell 5.1 ou posterior**

~~~powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\setup\scripts\setup-tools.ps1
~~~

O script instala Terraform, Terragrunt e as CLIs dos quatro provedores. Ele solicita o nome do produto e atualiza os caminhos das dependências. Use Terraform `>= 1.12.2, < 2.0`.

## Antes de gerar um plano

1. Autentique-se com as identidades de nuvem da sua organização.
2. Substitua os identificadores de contas, assinaturas, projetos ou tenancies. Ajuste também o armazenamento de estado e a VPN.
3. Selecione as unidades por conta, região, produto e ambiente em [`terragrunt/`](../terragrunt). Os módulos reutilizáveis ficam em [`terraform/modules/`](../terraform/modules).
4. Revise as [entradas de implantação](../README.md#deployment-inputs). As unidades do catálogo com `inputs = {}` precisam ser configuradas antes do uso.

Consulte o [armazenamento de estado](../README.md#terraform-state-storage) e a [base de rede](../README.md#networking-baseline) antes de inicializar o Terragrunt.

[Documentação completa em inglês](../README.md)

## Contribuir

Contribuições são bem-vindas. Descreva a mudança e como você a verificou. [Abrir um pull request](https://github.com/BradleyDavel/foundations-terragrunt/pulls).
