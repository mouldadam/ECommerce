param(
    [switch]$PublishDacpac,
    [string]$Configuration = 'Debug',
    [string]$TargetConnectionString = '',
    [switch]$DeployWebsite,
    [string]$ResourceGroup = '',
    [string]$WebAppName = '',
    [string]$ImageName = '',
    [string]$ImageTag = 'latest',
    [switch]$UseAcr,
    [string]$AcrName = '',
    [string]$Registry = ''
)

$projectPath = Join-Path $PSScriptRoot 'ECommerceDatabase.sqlproj'
if (-not (Test-Path $projectPath)) {
    Write-Error "SQL project not found at $projectPath"
    exit 1
}

Write-Host "Building SQL project..."
dotnet build $projectPath -c $Configuration

$dacpac = Join-Path $PSScriptRoot "bin\$Configuration\ECommerceDatabase.dacpac"
if (-not (Test-Path $dacpac)) {
    Write-Warning "DACPAC not found at $dacpac"
} else {
    Write-Host "DACPAC produced at: $dacpac"
}

if ($PublishDacpac) {
    if (-not $TargetConnectionString) {
        Write-Error "TargetConnectionString is required when PublishDacpac is specified."
        exit 1
    }
    if (-not (Test-Path $dacpac)) { Write-Error "DACPAC not found at $dacpac"; exit 1 }
    if (-not (Get-Command sqlpackage -ErrorAction SilentlyContinue)) {
        Write-Error "sqlpackage not found. Install from: https://learn.microsoft.com/sql/tools/sqlpackage"
        exit 1
    }
    Write-Host "Publishing DACPAC to target database..."
    sqlpackage /Action:Publish /SourceFile:$dacpac /TargetConnectionString:"$TargetConnectionString"
}

if ($DeployWebsite) {
    # call the deploy helper script included in the SQL project folder
    $deployScript = Join-Path $PSScriptRoot 'deploy-website-from-db.ps1'
    if (-not (Test-Path $deployScript)) {
        Write-Error "deploy-website-from-db.ps1 not found in SQL project folder"
        exit 1
    }

    $deployArgs = @()
    if ($UseAcr) { $deployArgs += @('-UseAcr') }
    if ($AcrName) { $deployArgs += @('-AcrName', $AcrName) }
    if ($Registry) { $deployArgs += @('-Registry', $Registry) }
    if ($ImageName) { $deployArgs += @('-Image', $ImageName) }
    if ($ImageTag) { $deployArgs += @('-ImageTag', $ImageTag) }
    if ($ResourceGroup) { $deployArgs += @('-ResourceGroup', $ResourceGroup) }
    if ($WebAppName) { $deployArgs += @('-WebAppName', $WebAppName) }

    Write-Host "Invoking deployment script with arguments: $deployArgs"
    & powershell -NoProfile -ExecutionPolicy Bypass -File $deployScript @deployArgs
}

Write-Host "build-and-deploy complete."