@description('Name of the App Service Plan')
param appServicePlanName string = 'ecommerce-plan'
param webAppName string = 'ecommerce-api'
param sqlServerName string = 'ecommercesql'
param sqlAdmin string = 'sqladmin'
param sqlPassword string

resource plan 'Microsoft.Web/serverfarms@2022-03-01' = {
  name: appServicePlanName
  location: resourceGroup().location
  sku: {
    name: 'P1v2'
    tier: 'PremiumV2'
  }
  kind: 'linux'
}

resource sql 'Microsoft.Sql/servers@2021-02-01-preview' = {
  name: sqlServerName
  location: resourceGroup().location
  properties: {
    administratorLogin: sqlAdmin
    administratorLoginPassword: sqlPassword
  }
  sku: {
    name: 'GP_Gen5_2'
  }
}

resource db 'Microsoft.Sql/servers/databases@2021-02-01-preview' = {
  parent: sql
  name: 'ECommerceDb'
  sku: {
    name: 'GP_Gen5_2'
  }
}

resource app 'Microsoft.Web/sites@2022-03-01' = {
  name: webAppName
  location: resourceGroup().location
  properties: {
    serverFarmId: plan.id
  }
}

output webAppUrl string = app.properties.defaultHostName
