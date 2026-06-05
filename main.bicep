// Parameters help make your template reusable across environments
@description('The location where the resource will be deployed. Defaults to the Resource Group location.')
param location string = resourceGroup().location

@description('The name of the storage account. Must be globally unique, lowercase, 3-24 characters.')
param storageAccountName string = 'store${uniqueString(resourceGroup().id)}'

@description('The storage tier (SKU) to deploy.')
@allowed([
  'Standard_LRS'
  'Standard_GRS'
  'Standard_ZRS'
  'Premium_LRS'
])
param storageSku string = 'Standard_LRS'

// Define the Storage Account resource
resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: storageSku
  }
  kind: 'StorageV2'
  properties: {
    accessTier: 'Hot'
    supportsHttpsTrafficOnly: true
    encryption: {
      services: {
        file: {
          keyType: 'Account'
          enabled: true
        }
        blob: {
          keyType: 'Account'
          enabled: true
        }
      }
      keySource: 'Microsoft.Storage'
    }
  }
}


{
  resources: [
    storageAccount
  ]
  vms: []
  networks: []
  firewalls: []
  group: {
    name: resourceGroup().name
    location: location
  }
}
