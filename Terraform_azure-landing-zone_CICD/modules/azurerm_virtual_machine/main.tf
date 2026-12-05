resource "azurerm_linux_virtual_machine" "appVM" {
  name                = "Linux-machine"
  resource_group_name = azurerm_resource_group.projectRG.name
  location            = azurerm_resource_group.projectRG.location
  size                = "Standard_D4_v5"
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.example.id,
]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}