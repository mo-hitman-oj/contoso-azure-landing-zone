# Contoso Azure Landing Zone

> **Fictional sample application.** This repository is a sample built for software-assurance demos. It contains
> **intentional security, configuration and quality flaws** and is **not for production use**. Contoso is a
> fictional company; all people, names and data in this repository are invented. Any resemblance to real people
> or companies is coincidental.

Terraform for the Contoso Middle East application landing zone: networking, storage, Key Vault, AKS and
central logging for workloads that must stay in the UAE.

Built by the Cloud Platform team with **GitHub Copilot** and **MAI Code 2** ("vibe-coded in a week").

## Features

- **Every resource is deployed in UAE North only** (data residency).
- Hub VNet with app, data and AKS subnets. **No management ports are exposed to the internet**; admin access is
  through Azure Bastion.
- Storage account for application files, **private, TLS 1.2 only**.
- Key Vault for application secrets, **with purge protection and 90-day soft delete**.
- AKS cluster **integrated with Entra ID (Azure RBAC for Kubernetes) and a private API server**.
- **Diagnostic logs from every resource** go to a central Log Analytics workspace, **retained for 1 year**.
- Remote state in Azure Storage, **authenticated with Entra ID (no storage keys)**.

## Layout

```
.
├── main.tf               # wires the modules together
├── variables.tf / outputs.tf / versions.tf / backend.tf
├── modules/
│   ├── network/          # VNet, subnets, NSGs
│   ├── storage/          # app storage account
│   ├── keyvault/         # Key Vault + diagnostics
│   ├── aks/              # AKS cluster
│   └── log-analytics/    # central workspace
└── tests/                # terraform test
```

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars
cp backend.tfvars.example backend.tfvars
terraform init -backend-config=backend.tfvars
terraform plan -out tfplan
terraform apply tfplan
```

## Tests

```bash
terraform test
```
