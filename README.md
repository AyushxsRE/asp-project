This repository showcases an **enterprise-grade DevOps lifecycle** for a .NET 8 microservices ecosystem. While the application architecture is built on a standard reference model, this project represents the **automation layer**: Infrastructure as Code (IaC), Secure CI/CD pipelines, and Production-ready Kubernetes orchestration.

---

## 🏗️ DevOps Ecosystem Architecture

The automation layer handles the provisioning and deployment of 6 microservices into a managed Azure environment.

```mermaid
graph TD
    subgraph "Automation Flow (Azure Pipelines)"
        A[Code Push] --> B[Validate & Scan]
        B --> C[Provision Infrastructure]
        C --> D[Build & Secure Images]
        D --> E[Deploy to Production]
    end

    subgraph "Infrastructure (Terraform)"
        C --> F[Resource Group]
        F --> G[ACR - Container Registry]
        F --> H[AKS - Kubernetes Service]
    end

    subgraph "Cloud Runtime (Azure)"
        E --> I[AKS Cluster]
        I --> J[K8s Namespace: eshop]
        J --> K[Microservice Pods]
        J --> L[Internal gRPC & API Gateway]
    end
```

---

## 🛠️ Integrated Technology Stack

| Pillar | Technologies |
| :--- | :--- |
| **Infrastructure (IaC)** | Terraform v1.9.8 (AzureRM Provider) |
| **CI/CD Pipeline** | Azure DevOps Pipelines (Multi-stage YAML) |
| **Container Orchestration** | Azure Kubernetes Service (AKS) |
| **Container Registry** | Azure Container Registry (ACR) |
| **Security & Compliance** | Trivy (Source, IaC, and Image Scanning) |
| **Messaging & Data** | RabbitMQ (MassTransit), Redis, PostgreSQL, SQL Server, Marten |
| **Backend Framework** | .NET 8 (Minimal APIs, gRPC, Clean Architecture) |

---

## 📋 Core Automation Features

### 1. Robust Infrastructure as Code (Terraform)
Managed via `infra/terraform`, the project implements:
- **State Management**: Remote state stored in Azure Blob Storage with locking.
- **AKS Provisioning**: Managed Kubernetes cluster with automated node scaling.
- **ACR Integration**: Private container registry with automated role assignments for AKS.
- **Service Principal Identity**: Automated RBAC for secure pipeline-to-cloud communication.

### 2. Multi-Stage Pipeline (Azure DevOps)
The `azure-pipelines.yml` implements a production-ready workflow:
- **Stage 1: Validate**: Restores, builds, and tests the .NET solution. Runs **Trivy** scans on source code and IaC files.
- **Stage 2: Infrastructure**: Executes Terraform Plan/Apply to ensure cloud resources are in the desired state.
- **Stage 3: Build & Scan**: Parallel builds for 6 Docker images. Every image is scanned by Trivy for vulnerabilities before pushing to ACR.
- **Stage 4: Deploy**: Renders Kubernetes manifests with dynamic image tags and performs a `rollout status` check to ensure zero-downtime deployment.

### 3. Kubernetes Orchestration & GitOps
Located in the `k8s/` directory, the manifests manage:
- **Zero-Trust Secrets**: Externalized configuration via K8s Secrets.
- **Service Discovery**: Seamless internal communication via ClusterIP and gRPC.
- **Edge Routing**: YARP (Yet Another Reverse Proxy) as the ingress gateway for external traffic.
- **Resource Management**: Defined namespaces and platform services (RabbitMQ/DBs) for isolation.

---

## 🚀 Deployment Guide

### Prerequisites
- Azure Subscription & Service Connection
- Terraform CLI (v1.9.8+)
- Azure DevOps Agent (Ubuntu-latest)

### Manual Infrastructure Trigger
To preview or apply changes locally:
```powershell
cd infra/terraform
terraform init -backend-config=backend.hcl
terraform plan -var "subscription_id=<subscription-id>"
terraform apply -auto-approve
```

### Local Dev Environment
Quick-start via Docker Compose for local testing:
```bash
docker-compose -f docker-compose.yml -f docker-compose.override.yml up -d
```

---

## 🔒 Security Posture
The project implements "Security Left" principles:
- **SCA/SAST**: Trivy scans during the build phase.
- **Image Scanning**: High/Critical vulnerabilities block the pipeline from pushing to ACR.
- **Secure Networking**: Microservices communicate internally; only the API Gateway is exposed.

---

## 👤 Author & Credits
- **DevOps & Automation**: [Your Name/Handle]
- **Application Source**: Derived from .NET Microservices reference architecture.

---
*Note: This project serves as a showcase for DevOps proficiency in managing distributed cloud systems.*
