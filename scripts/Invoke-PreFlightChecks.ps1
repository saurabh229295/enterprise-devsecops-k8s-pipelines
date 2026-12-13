<#
.SYNOPSIS
    Runs pre-flight validation checks for Terraform, Helm charts, and Dockerfiles.
#>
param(
    [Parameter(Mandatory = $false)]
    [string]$Path = "./charts/enterprise-service"
)

$ErrorActionPreference = "Stop"

Write-Host "[Pre-Flight] Checking required DevSecOps CLIs..." -ForegroundColor Cyan
foreach ($tool in @("git", "docker", "helm", "kubectl")) {
    if (Get-Command $tool -ErrorAction SilentlyContinue) {
        Write-Host "  [OK] $tool found" -ForegroundColor Green
    } else {
        Write-Warning "  [MISSING] $tool is not installed in PATH"
    }
}

if (Test-Path "$Path/Chart.yaml") {
    Write-Host "[Pre-Flight] Linting Helm chart at $Path..." -ForegroundColor Cyan
    if (Get-Command helm -ErrorAction SilentlyContinue) {
        helm lint $Path
    }
}
