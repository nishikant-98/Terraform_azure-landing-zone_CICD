# 🚀 Terraform Azure Landing Zone with CI/CD

## 📌 Project Overview

This project demonstrates the implementation of an **Azure Landing Zone using Terraform and GitHub Actions CI/CD**.

The objective is to provision and manage Azure infrastructure using Infrastructure as Code (IaC), following a modular and reusable Terraform architecture.

GitHub Actions automates the Terraform workflow, enabling consistent infrastructure deployment and management across multiple environments.

## 🏗️ Architecture

The project follows a modular Terraform architecture with environment-based configurations.

**Key Components:**

- **Microsoft Azure:** Cloud infrastructure platform.
- **Terraform:** Infrastructure as Code (IaC).
- **GitHub Actions:** CI/CD automation.
- **Terraform Modules:** Reusable infrastructure components.
- **Remote Backend:** Centralized Terraform state management.
- **Environment Management:** Separate configurations for different environments.

## 📂 Repository Structure

```text
Terraform_azure-landing-zone_CICD/
│
├── .github/
│   └── workflows/
│       └── main.yml
│
├── environments/
│   ├── dev/
│   ├── staging/
│   └── prod/
│
├── modules/
│   ├── networking/
│   ├── resource-group/
│   └── ...
│
├── .gitignore
│
└── README.md
```

*Note: Update the example module and environment names to match the actual repository folders.*

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud Infrastructure |
| Terraform | Infrastructure as Code |
| GitHub Actions | CI/CD Pipeline |
| Azure CLI | Azure Resource Management |
| Git & GitHub | Version Control |
| Terraform Modules | Reusable Infrastructure |
| Azure Storage | Remote Terraform State |

## ⚙️ Key Features

- Automated Azure infrastructure provisioning using Terraform.
- Modular and reusable Terraform code.
- Environment-based infrastructure management.
- Remote Terraform state management using Azure Storage.
- GitHub Actions-based CI/CD automation.
- Automated Terraform initialization and validation.
- Infrastructure deployment through version-controlled workflows.
- Scalable and maintainable infrastructure architecture.

## 🔄 CI/CD Workflow

The GitHub Actions pipeline automates the Terraform deployment process.

**Pipeline Execution Flow:**

1. Developer pushes code to the GitHub repository.
2. GitHub Actions workflow gets triggered.
3. Azure authentication is performed.
4. Terraform initializes the working directory.
5. Terraform validates the configuration.
6. Terraform plan identifies infrastructure changes.
7. Terraform apply provisions or updates Azure resources.

```text
Developer
    |
    v
Git Push
    |
    v
GitHub Repository
    |
    v
GitHub Actions Workflow
    |
    v
Azure Authentication
    |
    v
Terraform Init
    |
    v
Terraform Validate
    |
    v
Terraform Plan
    |
    v
Terraform Apply
    |
    v
Azure Infrastructure
```

## 🔐 Authentication & Security

The project can use Azure authentication through GitHub Actions using OpenID Connect (OIDC) and Workload Identity Federation.

Benefits:

- Passwordless authentication.
- No need to store long-lived Azure credentials.
- Secure authentication between GitHub Actions and Azure.
- Role-Based Access Control (RBAC).
- Improved secret management.

## 📋 Prerequisites

Before running this project, ensure you have:

- An active Microsoft Azure subscription.
- Terraform CLI installed.
- Azure CLI installed.
- GitHub repository.
- Appropriate Azure RBAC permissions.
- Azure Storage Account for remote Terraform state.
- GitHub Actions configured for Azure authentication.

## 🚀 Getting Started

**1. Clone the repository**

```bash
git clone <repository-url>
cd Terraform_azure-landing-zone_CICD
```

**2. Authenticate with Azure**

```bash
az login
```

**3. Initialize Terraform**

Navigate to the required environment directory:

```bash
cd environments/dev
terraform init
```

**4. Validate Terraform configuration**

```bash
terraform validate
```

**5. Review infrastructure changes**

```bash
terraform plan
```

**6. Deploy infrastructure**

```bash
terraform apply
```

## 🎯 Project Objectives

- Implement Infrastructure as Code best practices.
- Automate Azure infrastructure deployment.
- Build reusable Terraform modules.
- Implement CI/CD using GitHub Actions.
- Manage Terraform state remotely.
- Improve infrastructure consistency, security and scalability.

## 👨‍💻 Author

**Nishikant Mishra**

Cloud & DevOps Engineer

**Areas of Expertise:**
- Microsoft Azure
- Terraform
- GitHub Actions
- CI/CD Automation
- Infrastructure as Code
- Docker & Kubernetes
- DevSecOps

---

⭐ If you find this project useful, feel free to star the repository!
