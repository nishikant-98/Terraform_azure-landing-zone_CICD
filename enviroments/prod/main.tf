module "azurerm_resource_group" {
  source = "../../modules/azurerm_resource_group"
  Rg     = var.Rg
  
}
module "azurerm_virtual_network" {
  source = "../../modules/azurerm_virtual_network"
  vnet   = var.vnet
}

module "azurerm_subnet" {
  source = "../../modules/azurerm_subnet"
  subnet = var.subnet
}
module "azurerm_network_security_group" {
  source = "../../modules/azurerm_network_security_group"
  nsg    = var.nsg
}

module "azurerm_network_interface" {
  source = "../../modules/azurerm_network_interface"
  nic    = var.nic  
}

module "azurerm_public_ip" {
  source = "../../modules/azurerm_public_ip"
  public_ip    = var.pip
}

module "azurerm_virtual_machine" {
  source = "../../modules/azurerm_virtual_machine"
  vm     = var.vm
}


