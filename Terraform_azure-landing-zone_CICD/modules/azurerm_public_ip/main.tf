resource "azurerm_public_ip" "IP" {
  name                = var.pip.name
  resource_group_name = azurerm_resource_group.Rg.name
  location            = azurerm_resource_group.Rg.location
  allocation_method   = "Static"

  tags = {
    environment = "Production"
  }
}



