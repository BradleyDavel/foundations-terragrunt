<p align="center">
  <img src="assets/foundations-brick.webp" width="148" alt="Foundations">
</p>

<h1 align="center">FOUNDATIONS · Terragrunt</h1>

<p align="center">Infrastructure réutilisable pour AWS, Azure, Google Cloud et Oracle Cloud.</p>

<p align="center">
  <a href="../README.md#set-up-the-repository"><img src="https://img.shields.io/badge/IaC-Terragrunt-5730bd?style=flat-square" alt="Infrastructure as code · Terragrunt"></a>
  <a href="../LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT license"></a>
</p>

<p align="center">
  <a href="../README.md">English</a> &nbsp;·&nbsp; <a href="README.es.md">Español</a> &nbsp;·&nbsp; <strong>Français</strong> &nbsp;·&nbsp; <a href="README.pt-BR.md">Português (Brasil)</a> &nbsp;·&nbsp; <a href="README.zh-CN.md">简体中文</a>
</p>

## Démarrage

Exécutez le script ci-dessous depuis la racine du dépôt avec votre compte habituel.

**macOS ou Linux**

~~~bash
bash setup/scripts/setup-tools.sh
~~~

**Windows 10/11 avec PowerShell 5.1 ou ultérieur**

~~~powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\setup\scripts\setup-tools.ps1
~~~

Le script installe Terraform, Terragrunt et les CLI des quatre fournisseurs. Il demande le nom du produit et met à jour les chemins de dépendance. Utilisez une version de Terraform `>= 1.12.2, < 2.0`.

## Avant de générer un plan

1. Authentifiez-vous avec les identités cloud de votre organisation.
2. Remplacez les identifiants de compte, d’abonnement, de projet ou de tenancy. Adaptez également le stockage de l’état et les paramètres VPN.
3. Sélectionnez les unités par compte, région, produit et environnement dans [`terragrunt/`](../terragrunt). Les modules réutilisables se trouvent dans [`terraform/modules/`](../terraform/modules).
4. Consultez les [paramètres de déploiement](../README.md#deployment-inputs). Les unités du catalogue contenant `inputs = {}` doivent être configurées avant utilisation.

Consultez le [stockage de l’état](../README.md#terraform-state-storage) et le [socle réseau](../README.md#networking-baseline) avant d’initialiser Terragrunt.

[Documentation complète en anglais](../README.md)

## Contribuer

Les contributions sont les bienvenues. Décrivez le changement et comment vous l’avez vérifié. [Ouvrir une pull request](https://github.com/BradleyDavel/foundations-terragrunt/pulls).
