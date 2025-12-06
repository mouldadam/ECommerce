param(
    [string]$Action = 'help',
    [string]$DacpacPath = "ECommerceDatabase\bin\Debug\ECommerceDatabase.dacpac",
    [string]$TargetConnectionString = "Data Source=(localdb)\\mssqllocaldb;Initial Catalog=ECommerceDb;Integrated Security=True"
)

switch ($Action.ToLower()) {
    'help' {
        Write-Host "Usage:`n  .\create-migration.ps1 publish    - build SQL project and publish DACPAC using sqlpackage`n  .\create-migration.ps1 build      - build the SQL project (produces dacpac)`n"
    }
    'build' {
        Write-Host "Building SQL project to produce DACPAC..."
        dotnet build ..\ECommerceDatabase\ECommerceDatabase.sqlproj -c Debug
        Write-Host "DACPAC should be at: $DacpacPath"
    }
    'publish' {
        Write-Host "Publishing DACPAC using sqlpackage (make sure sqlpackage is installed)..."
        if (!(Test-Path $DacpacPath)) { Write-Error "DACPAC not found at $DacpacPath. Run build first."; exit 1 }
        sqlpackage /Action:Publish /SourceFile:$DacpacPath /TargetConnectionString:"$TargetConnectionString" /p:ExcludeObjectTypes=\"None\"
        Write-Host "If you prefer to run the post-deployment script locally, execute the SQL in ECommerceDatabase\Scripts\PostDeployment\Script.PostDeployment.sql against your DB." 
    }
    default { Write-Host "Unknown action. Run .\create-migration.ps1 help" }
}
