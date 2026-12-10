resource "azurerm_network_interface" "nic" {
  for_each = var.nic
  name               = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rgname

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}
data "azurerm_subnet" "subnet" {
  for_each = var.nic
  virtual_network_name = each.value.virtual_network_name  
  name                 = each.value.subnet_name
  resource_group_name = each.value.rgname
}
