# Enterprise DevSecOps CI/CD & Kubernetes Delivery Framework

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-DevSecOps-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/features/actions)
[![Azure DevOps](https://img.shields.io/badge/Azure_DevOps-YAML_Templates-0078D7?style=for-the-badge&logo=azuredevops&logoColor=white)](https://azure.microsoft.com/en-us/products/devops)
[![Docker](https://img.shields.io/badge/Docker-Multi--Stage_Build-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com/)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-Helm_%26_K8s-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![Trivy](https://img.shields.io/badge/Security-Trivy_%26_Checkov-1904DA?style=for-the-badge&logo=aquasecurity&logoColor=white)](https://trivy.dev/)

> **Reusable enterprise DevSecOps delivery framework combining GitHub Actions workflows, Azure DevOps YAML templates, Terraform validation/security/cost/drift pipelines, hardened multi-stage Docker builds, container vulnerability scanning, Helm charts, Kubernetes NetworkPolicies, and PowerShell automation helpers.**

---

## End-to-End DevSecOps Pipeline Flow

```mermaid
flowchart LR
    Code["Git Commit / PR"] --> Validate["Validate: fmt, lint, kubeconform"]
    Validate --> SecScan["Security Scan: Checkov, Trivy IaC, Gitleaks"]
    SecScan --> CostEst["FinOps: Infracost Diff"]
    CostEst --> Plan["Terraform Plan"]
    Plan -->|"Manual Gate Prod"| Apply["Terraform Apply"]

    Code --> DockerBuild["Docker Buildx Multi-Stage"]
    DockerBuild --> ImageScan["Trivy Image CVE Scan + SBOM"]
    ImageScan --> PushACR["Push Signed Image to Private ACR"]
    PushACR --> HelmDeploy["Helm Upgrade / K8s Rollout on AKS"]
    HelmDeploy --> Drift["Scheduled Drift Detection"]
```

---

## Repository Structure

```text
enterprise-devsecops-k8s-pipelines/
├── workflows/
│   └── github-actions/
│       ├── iac-devsecops.yml
│       ├── docker-k8s-deploy.yml
│       └── terraform-drift-detection.yml
├── azure-pipelines/
│   ├── azure-pipelines-iac.yml
│   └── templates/
│       ├── terraform-validate-scan.yml
│       ├── terraform-plan-apply.yml
│       └── docker-helm-deploy.yml
├── docker/
│   ├── Dockerfile
│   └── .dockerignore
├── charts/
│   └── enterprise-service/
│       ├── Chart.yaml
│       ├── values.yaml
│       └── templates/
│           ├── deployment.yaml
│           ├── service.yaml
│           ├── hpa.yaml
│           └── networkpolicy.yaml
├── k8s/
│   └── base/
│       ├── namespace.yaml
│       └── resource-quota.yaml
├── scripts/
│   ├── Invoke-PreFlightChecks.ps1
│   └── Invoke-HelmRollout.ps1
├── .gitignore
├── LICENSE
└── README.md
```

---

## Pipeline Capabilities

| Stage | Tooling | Enforcement Gate |
| :--- | :--- | :--- |
| **IaC Validation** | `terraform fmt`, `terraform validate`, `tflint`, `helm lint` | Fails fast on syntax or lint violations |
| **Security & Policy** | Checkov, Trivy (IaC + Container CVEs), Gitleaks | Blocks HIGH/CRITICAL CVEs and leaked credentials |
| **FinOps Estimation** | Infracost CLI | Posts monthly delta estimate onto pull requests |
| **Container Build** | Docker Buildx (non-root distroless/alpine) | Multi-stage image minimization and SBOM generation |
| **Kubernetes Delivery** | Helm v3 + AKS Workload Identity + NetworkPolicy | Zero-downtime rolling updates with HPA & readiness probes |
| **Drift Detection** | Scheduled GitHub Actions (`cron`) | Alerts platform engineering on out-of-band cloud changes |

---

## Quick Start

### Run Local Pre-Flight Checks (PowerShell)
```powershell
./scripts/Invoke-PreFlightChecks.ps1 -Path "./charts/enterprise-service"
```

### Build & Scan Docker Image Locally
```bash
docker build -f docker/Dockerfile -t enterprise-service:1.0.0 .
trivy image --severity HIGH,CRITICAL enterprise-service:1.0.0
```

### Deploy Helm Chart to AKS
```powershell
./scripts/Invoke-HelmRollout.ps1 -ReleaseName "enterprise-service" -Namespace "prod-workloads" -ImageTag "1.0.0"
```

---

## Author

**Saurabh Kumar** — DevOps Network Engineer
- Email: `singh.saurabh2292@gmail.com`
- LinkedIn: [linkedin.com/in/saurabh-kumar-682846328](https://www.linkedin.com/in/saurabh-kumar-682846328)
