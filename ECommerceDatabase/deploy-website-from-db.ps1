param(
    [bool]$DeployFromDb = $false,
    [string]$ResourceGroup = '',
    [string]$WebAppName = '',
    [string]$Image = '',
    [string]$ImageTag = 'latest',
    [bool]$UseAcr = $false,
    [string]$AcrName = '',
    [string]$Registry = ''
)

$toolsScript = Join-Path $PSScriptRoot 'Tools\deploy-website-from-db.ps1'
if (Test-Path $toolsScript) {
    Write-Host "Invoking Tools\deploy-website-from-db.ps1"
    & powershell -NoProfile -ExecutionPolicy Bypass -File $toolsScript -DeployFromDb:$DeployFromDb -ResourceGroup $ResourceGroup -WebAppName $WebAppName -Image $Image -ImageTag $ImageTag -UseAcr:$UseAcr -AcrName $AcrName -Registry $Registry
} else {
    Write-Error "Tools\deploy-website-from-db.ps1 not found."
}
