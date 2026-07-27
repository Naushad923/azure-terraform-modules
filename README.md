# Azure Terraform Modules

A collection of reusable Azure Terraform modules for deploying Azure infrastructure using Infrastructure as Code (IaC).

This repository demonstrates a modular Terraform architecture where the **environment (root module)** consumes multiple **child modules** to provision Azure resources.

---

## 🚀 Repository Structure

```
azure-terraform-modules/
│
├── environment/
│   └── preprod/
│       ├── main.tf
│       ├── provider.tf
│       ├── variable.tf
│       ├── terraform.tfvars
│
├── modules/
│   ├── azurerm_resource_group/
│   ├── azurerm_virtual_network/
│   ├── azurerm_subnet/
│   ├── azurerm_public_ip/
│   ├── azurerm_network_interface/
│   ├── azurerm_network_security_group/
│   ├── azurerm_virtual_machine/
│   ├── azurerm_nat_gateway/
│   └── azurerm_bastion_host/
│
├── README.md
└── .gitignore
```

---

# 📦 Available Modules

| Module | Description |
|---------|-------------|
| Resource Group | Creates Azure Resource Group |
| Virtual Network | Creates Azure Virtual Network |
| Subnet | Creates Azure Subnet |
| Public IP | Creates Azure Public IP |
| Network Interface | Creates Azure NIC |
| Network Security Group | Creates Azure NSG |
| Virtual Machine | Creates Azure Windows/Linux VM |
| NAT Gateway | Creates Azure NAT Gateway |
| Bastion Host | Creates Azure Bastion |

---

# 🏗 Architecture

```
Preprod Environment (Root Module)
        │
        ▼
Resource Group
        │
        ▼
Virtual Network
        │
        ▼
Subnet
        │
 ┌──────┴───────────┐
 ▼                  ▼
Public IP      NAT Gateway
 │
 ▼
Network Interface
 │
 ▼
Virtual Machine
 │
 ▼
Bastion Host (Secure Management)
```

---

# 🛠 Prerequisites

- Terraform >= 1.5
- Azure CLI
- Azure Subscription
- Git

---

# ▶ Deployment

Clone the repository

```bash
https://github.com/Naushad923/azure-terraform-modules.git
```

Go to environment

```bash
cd environment/preprod
```

Initialize Terraform

```bash
terraform init
```

Validate

```bash
terraform validate
```

Plan

```bash
terraform plan
```

Deploy

```bash
terraform apply
```

Destroy

```bash
terraform destroy
```

---

# 📁 Module Example

```hcl
module "resource_group" {
  source    = "../../modules/azurerm_resource_group"
  rg_detail = var.rg_details
```

---

# ✨ Features

- Modular Terraform Architecture
- Parent (Root) Module
- Reusable Child Modules
- Azure Best Practices
- Infrastructure as Code (IaC)
- Easy to Extend
- Production-ready Folder Structure
- Environment-based Deployment

---

# 📅 Planned Modules

- Azure Key Vault
- Azure Application Gateway
- Azure Load Balancer
- Azure Firewall
- Azure Route Table
- Azure Private Endpoint
- Azure Log Analytics
- Azure Recovery Services Vault
- Azure Virtual Network Peering
