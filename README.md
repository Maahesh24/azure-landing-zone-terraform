# 🏗️ Azure Landing Zone with Terraform

> A modular, portfolio-ready Azure foundation built with Terraform — Resource Group, Virtual Network, Subnets, NSG and Key Vault, repeatable across **dev / qa / prod**.

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white) ![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)

## 🗺️ Architecture / Flow

```mermaid
flowchart TD
    TF[Terraform] --> ENV{Environment}
    ENV --> DEV[environments/dev]
    ENV --> QA[environments/qa]
    ENV --> PROD[environments/prod]
    DEV & QA & PROD --> MOD[modules/landing-zone]
    MOD --> RG[Resource Group]
    RG --> VNET[Virtual Network]
    VNET --> APP[App Subnet]
    VNET --> DATA[Data Subnet]
    APP --> NSG[Network Security Group]
    RG --> KV[Key Vault - RBAC, purge protection]
```

## 🛠️ Tech Stack
- Terraform (>= 1.5) with the `azurerm` provider (~> 3.0)
- Microsoft Azure: Resource Group, VNet, Subnets, NSG, Key Vault
- Remote state pattern: Azure Storage backend (configure per environment)

## ✨ Features
- **Reusable module** (`modules/landing-zone`) — one codebase, three environments
- Environment folders (`environments/dev|qa|prod`) with their own variables and backend key
- Least-privilege NSG rules (HTTPS in, deny-all fallback at lower priority)
- Key Vault with RBAC authorization, soft-delete and purge protection
- Consistent naming + tags (`environment`, `owner`, `managed_by = terraform`)
- Outputs for RG name, VNet ID, subnet IDs and Key Vault URI for downstream stacks

## 📁 Repository Structure
```text
modules/landing-zone/   # main.tf, variables.tf, outputs.tf
environments/dev/       # main.tf + terraform.tfvars.example
environments/qa/
environments/prod/
```

## ▶️ How to Run
> ⚠️ Portfolio / learning project. Review costs and use your own Azure subscription. No secrets are stored in this repo.

```bash
az login
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt -check && terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```
Repeat from `environments/qa` or `environments/prod` with that environment's backend and variables.

## 🎯 Interview Talking Points
- Why modules + per-environment roots instead of Terraform workspaces alone
- Remote state, state locking, and why prod state must be isolated
- NSG rule priority, subnet segmentation (app vs data tier)
- Key Vault RBAC vs access policies; soft-delete / purge protection trade-offs
- `plan` review in PRs, drift detection, and tagging for cost governance

## 👤 Author
**Mahesh Potdar** — Azure DevOps Engineer · [GitHub](https://github.com/Maahesh24)
