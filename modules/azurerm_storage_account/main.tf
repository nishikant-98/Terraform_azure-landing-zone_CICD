resource "azurerm_storage_account" "storageaccount" {
  name                     = "storage123"
  resource_group_name      = azurerm_resource_group.projectRG.name
  location                 = azurerm_resource_group.projectRG.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
}