
module "resource_group" {
  source = "./modules/azurerm_resource_group"
  rgs    = var.rgs
}


module "Vnet" {
  depends_on = [module.resource_group]
  source     = "./modules/azurerm_Vnet"
  Vnet       = var.Vnet
}

module "subnet" {
  depends_on = [module.Vnet]
  source     = "./modules/azurerm_subnet"
  subnet     = var.subnet
}

module "nic" {
  depends_on = [module.subnet]
  source     = "./modules/azurerm_interface_card"
  nic        = var.nic
}

module "vm" {
  depends_on = [module.nic]
  source     = "./modules/azurerm_virtual_machine"
  vm         = var.vm
}

