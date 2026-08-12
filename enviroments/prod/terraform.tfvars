rgs = {
  rg1 = {
    name     = "myresourcegroup"
    location = "East US"
  }
}

subnet = {
  subnet1 = {
    name                 = "frontent"
    resource_group_name  = "myresourcegroup"
    virtual_network_name = "Vnet"
    address_prefixes     = ["10.0.1.0/16"]

    subnet2 = {
      name                 = "backend"
      resource_group_name  = "myresourcegroup"
      virtual_network_name = "Vnet"
      address_prefixes     = ["10.0.2.0/16"]
    }
  }
}

nic = {
  nic1 = {
  name                  = "mynic"
  location              = "East US"
  resource_group_name   = "myresourcegroup"
  ip_configuration_name = "myipconfig"
  subnet_id             = azurerm_subnet.subnet.id
}
nic2 = {
  name                  = "mynic2"
  location              = "East US"
  resource_group_name   = "myresourcegroup"
  ip_configuration_name = "myipconfig2"
  subnet_id             = azurerm_subnet.subnet.id
}
}

vm = {
  name                = "myvm"
  location            = "East US"
  resource_group_name = "myresourcegroup"
  size                = "Standard_DS1_v2"
  admin_username      = "testadmin"
  nic_id              = azurerm_network_interface.nic.id
  admin_password      = "Password1234!"
}
Vnet = {
  name                = "Vnet"
  location            = "East US"
  resource_group_name = "myresourcegroup"
  address_space       = ["10.0.0.0/24"]
}

pip = {
  name                = "pip"
  location            = "East US"
  resource_group_name = "rgs"
  allocation_method   = "Dynamic"
}