<#
.SYNOPSIS
    Performs an atomic Helm upgrade/install with rollout verification on AKS.
#>
param(
    [Parameter(Mandatory = $true)][string]$ReleaseName,
    [Parameter(Mandatory = $true)][string]$Namespace,
    [Parameter(Mandatory = $true)][string]$ImageTag,
    [Parameter(Mandatory = $false)][string]$ChartPath = "./charts/enterprise-service"
)

$ErrorActionPreference = "Stop"

Write-Host "Deploying $ReleaseName (tag: $ImageTag) to namespace $Namespace..." -ForegroundColor Cyan
helm upgrade --install $ReleaseName $ChartPath `
    --namespace $Namespace `
    --create-namespace `
    --set image.tag=$ImageTag `
    --atomic `
    --timeout 5m

kubectl rollout status deployment/$ReleaseName -n $Namespace --timeout=180s
