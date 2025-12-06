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

if (-not $DeployFromDb) {
    Write-Host "DeployFromDb is false; skipping website deployment. To enable set /p:DeployWebsiteFromDb=true when building the SQL project."
    exit 0
}

if (-not (Get-Command az -ErrorAction SilentlyContinue)) {
    Write-Error "Azure CLI 'az' is not installed or not available in PATH. Aborting deployment."
    exit 1
}

if ([string]::IsNullOrEmpty($WebAppName) -or [string]::IsNullOrEmpty($ResourceGroup)) {
    Write-Error "ResourceGroup and WebAppName must be provided to deploy the web app. Aborting."
    exit 1
}

# Determine full image name
if ($UseAcr) {
    if ([string]::IsNullOrEmpty($AcrName)) { Write-Error "AcrName required when UseAcr is true"; exit 1 }
    $acr = az acr show -n $AcrName --query loginServer -o tsv
    if (-not $acr) { Write-Error "Unable to resolve ACR login server for $AcrName"; exit 1 }
    $imageFull = "$acr/$Image:$ImageTag"
    Write-Host "Using ACR image: $imageFull"
    # Login to ACR
    az acr login -n $AcrName
    docker build -t $imageFull ..\ECommerceAPI
    docker push $imageFull
} else {
    if ([string]::IsNullOrEmpty($Registry)) { Write-Error "Registry must be provided when not using ACR"; exit 1 }
    $imageFull = "$Registry/$Image:$ImageTag"
    Write-Host "Using registry image: $imageFull"
    docker build -t $imageFull ..\ECommerceAPI
    docker push $imageFull
}

# Update the web app to use the new custom container image
Write-Host "Updating Web App '$WebAppName' in resource group '$ResourceGroup' to use image: $imageFull"
az webapp config container set --name $WebAppName --resource-group $ResourceGroup --docker-custom-image-name $imageFull

Write-Host "Deployment trigger complete. Verify web app restart and logs in Azure Portal or via 'az webapp log tail'."
