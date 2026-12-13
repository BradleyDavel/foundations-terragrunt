<p align="center">
  <img src="assets/foundations-brick.webp" width="148" alt="Foundations">
</p>

<h1 align="center">FOUNDATIONS · Terragrunt</h1>

<p align="center">适用于 AWS、Azure、Google Cloud 和 Oracle Cloud 的可复用基础设施。</p>

<p align="center">
  <a href="../README.md#set-up-the-repository"><img src="https://img.shields.io/badge/IaC-Terragrunt-5730bd?style=flat-square" alt="Infrastructure as code · Terragrunt"></a>
  <a href="../LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT license"></a>
</p>

<p align="center">
  <a href="../README.md">English</a> &nbsp;·&nbsp; <a href="README.es.md">Español</a> &nbsp;·&nbsp; <a href="README.fr.md">Français</a> &nbsp;·&nbsp; <a href="README.pt-BR.md">Português (Brasil)</a> &nbsp;·&nbsp; <strong>简体中文</strong>
</p>

## 快速开始

使用日常账户在仓库根目录运行对应的安装脚本。

**macOS 或 Linux**

~~~bash
bash setup/scripts/setup-tools.sh
~~~

**Windows 10/11，PowerShell 5.1 或更高版本**

~~~powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\setup\scripts\setup-tools.ps1
~~~

脚本会安装 Terraform、Terragrunt 和四家云服务商的 CLI，提示输入产品名称，并更新依赖路径。Terraform 的版本范围为 `>= 1.12.2, < 2.0`。

## 生成计划前

1. 使用组织的云身份完成身份验证。
2. 替换账号、订阅、项目或租户的占位标识，并调整状态存储和 VPN 配置。
3. 在 [`terragrunt/`](../terragrunt) 中按账号、区域、产品和环境选择单元。可复用模块位于 [`terraform/modules/`](../terraform/modules)。
4. 查看[部署输入参数](../README.md#deployment-inputs)。目录中使用 `inputs = {}` 的单元须先配置再使用。

初始化 Terragrunt 前，请查看[状态存储](../README.md#terraform-state-storage)和[网络基线](../README.md#networking-baseline)。

[完整英文文档](../README.md)

## 参与贡献

欢迎贡献。请说明改动内容以及你是如何验证的。 [提交拉取请求](https://github.com/BradleyDavel/foundations-terragrunt/pulls).
