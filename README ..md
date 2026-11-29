
## 🚀 Automated Azure DevOps Multi-Stage YAML CI/CD Pipeline for a Full-Stack Blogging Application Using Microsoft Azure

![Azure](https://img.shields.io/badge/Azure-Cloud-0078D4?logo=microsoftazure)
![Azure DevOps](https://img.shields.io/badge/Azure-DevOps-0078D7?logo=azuredevops)
![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?logo=docker)
![Kubernetes](https://img.shields.io/badge/Kubernetes-AKS-326CE5?logo=kubernetes)
![Terraform](https://img.shields.io/badge/Terraform-IaC-844FBA?logo=terraform)
![React](https://img.shields.io/badge/Frontend-React-61DAFB?logo=react)
![Node.js](https://img.shields.io/badge/Backend-Node.js-339933?logo=nodedotjs)
![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-4169E1?logo=postgresql)

## 📌 Project Overview

This project focuses on designing and implementing an end-to-end Azure DevOps Multi-Stage YAML CI/CD pipeline for a Full-Stack Blogging Application.

The application is designed using React.js for the frontend, Node.js and Express.js for the backend, and PostgreSQL as the database.

Azure DevOps is used to automate the software delivery lifecycle, including application build, testing, code quality analysis, security scanning, Docker image creation, and deployment to Azure Kubernetes Service (AKS).

The project demonstrates practical DevOps and DevSecOps concepts using Microsoft Azure cloud services and modern automation tools.

## 🎯 Project Objectives

- Develop a full-stack blogging application.
- Implement Azure DevOps Multi-Stage YAML CI/CD pipelines.
- Automate application build and testing.
- Integrate SonarQube for code quality analysis.
- Integrate Trivy for vulnerability scanning.
- Containerize applications using Docker.
- Store Docker images in Azure Container Registry (ACR).
- Provision cloud infrastructure using Terraform.
- Deploy applications to Azure Kubernetes Service (AKS).
- Manage Kubernetes deployments using Helm.
- Secure secrets using Azure Key Vault.
- Monitor application and infrastructure using Prometheus and Grafana.

## 🏗️ Project Architecture

```text
                 Developer
                     |
                     v
               GitHub Repository
                     |
                     v
              Azure DevOps Pipeline
                     |
                     v
                 Build Stage
                     |
                     v
                 Test Stage
                     |
                     v
            SonarQube Code Analysis
                     |
                     v
               Trivy Security Scan
                     |
                     v
                Docker Build
                     |
                     v
          Azure Container Registry
                     |
                     v
             Azure Kubernetes Service
                     |
              +------+------+
              |             |
              v             v
          React UI      Node.js API
                            |
                            v
                        PostgreSQL
                            
               Monitoring and Logging
                            |
                            v
                  Prometheus + Grafana
```

## 🛠️ Technologies and Tools

| Category | Technology |
|---|---|
| Cloud Platform | Microsoft Azure |
| Source Code Management | Git, GitHub |
| CI/CD | Azure DevOps |
| Pipeline | Multi-Stage YAML |
| Frontend | React.js, Vite |
| Backend | Node.js, Express.js |
| Database | PostgreSQL |
| Containerization | Docker |
| Container Registry | Azure Container Registry |
| Orchestration | Azure Kubernetes Service |
| Infrastructure as Code | Terraform |
| Package Management | Helm |
| Code Quality | SonarQube |
| Security Scanning | Trivy |
| Secrets Management | Azure Key Vault |
| Monitoring | Prometheus, Grafana |

## 📁 Planned Project Structure

```text
azure-devops-multistage-project/
│
├── frontend/
├── backend/
├── database/
│
├── azure-pipelines/
│   ├── azure-pipelines.yml
│   └── templates/
│
├── terraform/
│
├── kubernetes/
│
├── helm/
│
├── security/
│
├── monitoring/
│
├── docker-compose.yml
├── .env.example
├── .gitignore
└── README.md
```

## 🔄 CI/CD Pipeline Workflow

The Azure DevOps pipeline is designed with the following stages:

1. **Source Checkout:** Retrieve source code from GitHub.
2. **Build:** Install dependencies and build frontend and backend applications.
3. **Testing:** Execute automated application tests.
4. **Code Quality:** Analyze source code using SonarQube.
5. **Security Scanning:** Scan application dependencies and container images using Trivy.
6. **Docker Build:** Build frontend and backend Docker images.
7. **Push to ACR:** Publish Docker images to Azure Container Registry.
8. **Deployment:** Deploy the application to Azure Kubernetes Service.
9. **Monitoring:** Monitor application health and infrastructure using Prometheus and Grafana.

## ☁️ Azure Cloud Services

| Azure Service | Purpose |
|---|---|
| Azure Resource Group | Resource organization |
| Azure Container Registry | Docker image storage |
| Azure Kubernetes Service | Container orchestration |
| Azure Key Vault | Secure secret management |
| Azure Monitor | Cloud resource monitoring |
| Azure DevOps | CI/CD automation |

## 🏗️ Infrastructure as Code

Terraform is planned for provisioning and managing Azure infrastructure.

Typical Terraform workflow:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

## 🐳 Containerization

Docker is used to package the frontend and backend applications into portable containers.

Docker Compose is used for local multi-container application development and testing.

Example commands:

```bash
docker compose build
docker compose up -d
docker compose ps
docker compose down
```

## ☸️ Kubernetes Deployment

Azure Kubernetes Service (AKS) is the target deployment platform.

Kubernetes configurations are planned for:

- Namespaces
- Deployments
- Services
- Ingress
- Health checks
- Resource limits
- Application configuration

## 🔐 DevSecOps Integration

Security is incorporated into the CI/CD workflow through:

- SonarQube code quality analysis.
- Trivy vulnerability scanning.
- Azure Key Vault secret management.
- Secure pipeline variables.
- Container image scanning.
- Kubernetes security best practices.

## 📊 Monitoring and Observability

**Prometheus**
- Collect application and infrastructure metrics.
- Monitor resource utilization.
- Track service health.

**Grafana**
- Create monitoring dashboards.
- Visualize CPU and memory usage.
- Monitor application performance.

## 🎓 Key Learning Outcomes

- Azure cloud fundamentals.
- Azure DevOps pipeline automation.
- Multi-stage YAML pipeline implementation.
- Docker containerization.
- Kubernetes and AKS deployment.
- Terraform Infrastructure as Code.
- Helm deployment management.
- DevSecOps security integration.
- Monitoring and observability.

## 👩‍💻 Author

**Bhagyashree Manglekar**

GitHub: [Bhagyashree0603](https://github.com/Bhagyashree0603)

## 📌 Project Status

**Status: Planning / Under Development**

This repository documents the architecture and planned implementation of an Azure DevOps Multi-Stage YAML CI/CD project. Individual components will be marked as completed after implementation and validation.

## 📄 License

This project is intended for educational and learning purposes.