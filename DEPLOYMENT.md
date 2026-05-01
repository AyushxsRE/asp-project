# Deployment Notes

## Local Docker run

From `src`:

```powershell
docker compose up -d
```

Open:

```text
http://localhost:6005
```

Useful checks:

```powershell
docker ps
docker compose logs shopping.web
```

## Terraform preview

Terraform is downloaded locally to `.tools/terraform/terraform.exe`.

From `infra/terraform`:

```powershell
..\..\.tools\terraform\terraform.exe init
..\..\.tools\terraform\terraform.exe validate
..\..\.tools\terraform\terraform.exe plan -out main.tfplan -var "subscription_id=5245c9a9-36d9-4c45-8f84-565c9c9d8271"
```

The plan previews Azure resources only. It does not create them.

## Terraform apply

This creates paid Azure resources:

```powershell
..\..\.tools\terraform\terraform.exe apply main.tfplan
```

The current plan creates:

- Azure Resource Group
- Azure Container Registry
- Azure Kubernetes Service
- ACR pull permission for AKS
- Random suffix for unique names

## Azure DevOps pipeline

The pipeline file is:

```text
azure-pipelines.yml
```

Before running it, create an Azure DevOps service connection named:

```text
azure-arm-connection
```

The pipeline automatically:

1. Builds and tests the .NET solution.
2. Runs NuGet and Trivy security checks.
3. Creates/updates Azure infrastructure with Terraform.
4. Builds and scans Docker images.
5. Pushes images to ACR.
6. Deploys Kubernetes manifests to AKS.
