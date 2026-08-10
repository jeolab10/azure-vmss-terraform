# Azure Virtual Machine Scale Set (VMSS) Deployment Using Terraform & GitHub Actions
# Overview

This project demonstrates how to provision and manage a highly available, scalable web application infrastructure on Microsoft Azure using Terraform (Infrastructure as Code) and GitHub Actions.

The solution deploys an Azure Virtual Machine Scale Set (VMSS) behind an Azure Standard Load Balancer, automatically installs and configures Nginx using Cloud-Init, and enables automatic scaling based on CPU utilization.

Infrastructure deployment is fully automated through Terraform, while GitHub Actions provides Continuous Integration and Continuous Deployment (CI/CD) for infrastructure changes.

# Business Scenario
A global software company requires a cloud-native web platform capable of handling fluctuating traffic without manual intervention.

The infrastructure must:
Automatically scale application instances based on demand.
Distribute traffic efficiently across multiple servers.
Ensure high availability and fault tolerance.
Reduce operational overhead through Infrastructure as Code.
Enable automated infrastructure deployment using GitHub Actions.
Follow Azure security and cloud best practices.

To meet these requirements, an Azure Virtual Machine Scale Set was deployed using Terraform and integrated with GitHub Actions for automated deployments.

# Objectives
- Deploy an Azure Virtual Machine Scale Set.
- Provision Azure infrastructure using Terraform.
- Deploy Ubuntu 22.04 virtual machines.
- Configure Azure Load Balancer.
- Deploy Nginx automatically using Cloud-Init.
- Configure autoscaling using Azure Monitor.
- Secure infrastructure using Network Security Groups.
- Integrate Terraform deployment with GitHub Actions.
- Implement GitHub OIDC authentication.
- Validate successful deployment using browser and CLI.

# Solution Architecture
```
                    Internet
                        │
                        ▼
              Azure Public IP Address
                        │
                        ▼
            Azure Standard Load Balancer
                        │
               HTTP Health Probe
                        │
                        ▼
              Backend Address Pool
                        │
        ┌───────────────┴───────────────┐
        ▼                               ▼
 VMSS Instance 1                 VMSS Instance 2
 Ubuntu 22.04                    Ubuntu 22.04
        │                               │
        ▼                               ▼
       Nginx                           Nginx
        │                               │
        └───────────────┬───────────────┘
                        ▼
                Azure Virtual Network
                        │
                        ▼
            Network Security Group
```

# Technology Used
- Microsoft Azure
- Terraform
- GitHub Actions
- GitHub OIDC Authentication
- Azure CLI
- Ubuntu Server 22.04 LTS
- Azure Virtual Machine Scale Set
- Azure Load Balancer
- Azure Monitor
- Azure Virtual Network
- Azure Network Security Group
- Cloud-Init
- Nginx
- Git
- GitHub

# Key Azure Resources
- Resource Group
- Virtual Network
- Subnet
- Network Security Group
- Public IP Address
- Azure Load Balancer
- Backend Address Pool
- Health Probe
- Load Balancing Rule
- Virtual Machine Scale Set
- Azure Monitor Autoscale
- Managed Identity

# Implementation Summary
Infrastructure Deployment

All Azure infrastructure was provisioned using Terraform. The deployment created a dedicated resource group, networking components, Azure Load Balancer, Virtual Machine Scale Set, and Azure Monitor autoscaling.
SSH key authentication was configured during VM deployment, eliminating password-based login and improving server security. The administrator connects securely from Git Bash using the generated private key.

# Secure Infrastructure
The solution uses:
SSH key authentication
Azure RBAC
Managed Identity
Network Security Groups
GitHub OIDC authentication
Cloud-Init automation

# Highly Availability
Traffic is distributed across multiple VMSS instances using Azure Standard Load Balancer.
Health probes automatically detect unhealthy instances.

# Autoscaling
Azure Monitor automatically:
Scales Out when CPU exceeds 70%
Scales In when CPU drops below 30%
The deployment was validated by:

# Continuous Deployment
GitHub Actions automatically performs:
- Terraform Format
- Terraform Validate
- Terraform Plan
- Terraform Apply

# Validation
The deployment was validated by:
- Successfully deploying Terraform resources.
- Verifying VM Scale Set instances.
- Confirming Azure Load Balancer health.
- Accessing the web application using the Load Balancer Public IP.
- Verifying Nginx installation.
- Testing autoscaling configuration.
- Confirming successful GitHub Actions workflow execution.
- Validating Terraform outputs.

# Project Screenshot
# Solution Architecture
<img width="1536" height="1024" alt="solution-architecture" src="https://github.com/user-attachments/assets/58ab3545-cc0e-482e-9058-c1a916382c77" />

# Resource Group
<img width="844" height="368" alt="resource-group" src="https://github.com/user-attachments/assets/13f5f3e4-8090-4739-a3e8-344ae38b2536" />

# vmss-overview
<img width="929" height="347" alt="vmss-overview" src="https://github.com/user-attachments/assets/3f4a144a-604a-4c82-aeb1-86c092a3a6e8" />

# NSG-Rules
<img width="941" height="379" alt="nsg-rule" src="https://github.com/user-attachments/assets/507483e7-b5df-40aa-8ff8-1c05e810bce9" />

# virtual-network
<img width="920" height="356" alt="virtual-network" src="https://github.com/user-attachments/assets/d52a77c6-fadb-406c-8d90-5a441edcad1b" />

# load-balancer
<img width="841" height="377" alt="load-balancer" src="https://github.com/user-attachments/assets/32518957-a30d-45f1-b090-901f588a9974" />

# health-probe
<img width="938" height="366" alt="health-probe" src="https://github.com/user-attachments/assets/f5586c95-4c5b-4b74-bddd-4d6b4b0cf9e9" />

# backend-pool
<img width="944" height="368" alt="backend-pool" src="https://github.com/user-attachments/assets/9c989561-a6fb-4cdd-9c1d-fda05002d2d5" />

# azure-monitor
<img width="937" height="360" alt="azure-monitor" src="https://github.com/user-attachments/assets/7c2b25d6-e761-4613-8a4b-e114f86ceabf" />

# nginx-browser
<img width="761" height="272" alt="nginx-browser" src="https://github.com/user-attachments/assets/9a87f03a-c9d8-45db-a502-d1a5acf59490" />

# terraform-validate
<img width="442" height="56" alt="terraform-validate" src="https://github.com/user-attachments/assets/7181ce21-15c5-4e77-a2ef-6b201a06bd06" />

# terraform-plan
<img width="456" height="140" alt="terraform-plan" src="https://github.com/user-attachments/assets/7a0dd459-6a01-4749-8156-4732f19a1f98" />

# github-actions-workflow
<img width="685" height="194" alt="github-actions-workflow" src="https://github.com/user-attachments/assets/c508b6b9-0a24-4cbd-9c29-a4a20cd511be" />

# github-actions-success
<img width="481" height="154" alt="github-actions-success" src="https://github.com/user-attachments/assets/5cfa4a4d-1c0e-445e-ab64-bca55b7fc9ec" />

# Repository Structures
```
azure-vmss-terraform/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── terraform/
│   ├── providers.tf
│   ├── variables.tf
│   ├── terraform.tfvars
│   ├── main.tf
│   ├── outputs.tf
│   ├── cloud-init.yaml
│   └── backend.tf
│
├── screenshots/
│   ├── architecture.png
│   ├── terraform-plan.png
│   ├── terraform-apply.png
│   ├── vmss-overview.png
│   ├── load-balancer.png
│   ├── autoscale-settings.png
│   ├── github-actions-success.png
│   └── website.png
│
├── .gitignore
└── README.md
```

# Skill Demonstrated
- Microsoft Azure Administration
- Infrastructure as Code (Terraform)
- Azure Virtual Machine Scale Sets
- Azure Load Balancer
- Azure Networking
- Azure Monitor
- Azure Autoscaling
- GitHub Actions
- GitHub OIDC Authentication
- Azure CLI
- Linux Administration
- Cloud-Init Automation
- Nginx Web Server
- Git & GitHub
- CI/CD Automation
- Cloud Security
- DevOps Engineering

# Result

The project successfully deployed a highly available and scalable web application on Microsoft Azure using Terraform.
The infrastructure automatically provisions multiple virtual machine instances, distributes incoming traffic through Azure Load Balancer, scales dynamically based on CPU utilization, and integrates GitHub Actions for automated infrastructure deployment, demonstrating enterprise-grade cloud engineering and DevOps practices.

# Future Improvements
- Azure Application Gateway
- Azure Front Door
- Azure Key Vault
- Azure Bastion
- Azure Firewall
- Azure Log Analytics
- Azure Monitor Alerts
- Azure Storage Remote Backend
- Blue-Green Deployments
- Canary Deployments
- AKS Migration
- Azure Container Apps

# Learning Outcomes

By completing this project, I gained hands-on experience in:
Azure Infrastructure as Code with Terraform
VM Scale Set deployment and administration
Azure Load Balancer configuration
Azure networking and security
Cloud-Init automation
GitHub Actions CI/CD
GitHub OIDC authentication
Azure Monitor autoscaling
Linux administration
Production-grade cloud deployment practices

# Author

**Joseph Alabi**

Cloud Infrastructure Engineer | Azure Administrator | DevOps Engineer

GitHub: https://github.com/jeolab10

LinkedIn: www.linkedin.com/in/josephalabi
