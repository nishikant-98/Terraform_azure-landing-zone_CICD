module "azurerm_resource_group" {
  source = "../../modules/azurerm_resource_group"
  Rg     = var.Rg
  
}
module "azurerm_virtual_network" {
  depends_on = [ module.azurerm_resource_group ]
  source = "../../modules/azurerm_virtual_network"
  vnet   = var.vnet
}

module "azurerm_subnet" {
  depends_on = [ module.azurerm_virtual_network ]
  source = "../../modules/azurerm_subnet"
  subnet = var.subnet
}
module "azurerm_network_security_group" {
  depends_on = [ module.azurerm_resource_group ]
  source = "../../modules/azurerm_network_security_group"
  nsg    = var.nsg
}

module "azurerm_network_interface" {
  depends_on = [ module.azurerm_subnet ]
  source = "../../modules/azurerm_network_interface"
  nic    = var.nic
}

module "azurerm_public_ip" {
  depends_on = [ module.azurerm_resource_group ]
  source = "../../modules/azurerm_public_ip"
  pip = var.pip
}

module "azurerm_virtual_machine" {
  depends_on = [ module.azurerm_network_interface ]
  source = "../../modules/azurerm_virtual_machine"
  vm     = var.vm
}
