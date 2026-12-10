Rg = {
  rg1 = {
    name     = "rg1"
    location = "eastus"
  }
}

storage = {
  sa1 = {
    name                     = "sa1"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnet = {
  vnet1 = {
    name          = "vnet1"
    location     =  "eastus"
    resource_group_name  = "rg1"
    address_space = ["10.0.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    name             = "subnet1"
    resource_group_name ="rg1"
    virtual_network_name = "vnet1"
    address_prefixes = ["10.0.1.0/24"]
  }
}

nic = {
  nic1 = {
    name = "nic"
    location = "eastus"
    rgname = "rg1"
    virtual_network_name = "vnet1" 
    subnet_name = "subnet1"
  }
}

pip = {
  pip1 = {
    name              = "pip1"
    location = "eastus"
    resource_group_name ="rg1"
    }
}

nsg = {
  nsg1 = {
    name = "nsg1"
    location ="useast"
    rgname = "rg1"
  }
}

vm = {
  vm1 = {
    name    = "vm1"
    resource_group_name ="rg1"
    location ="eastus"
    vm_size = "Standard_D4_v5"
    nic_name = "nic"

    delete_os_disk_on_termination    = true
    delete_data_disks_on_termination = true

    os_profile = {
      computer_name  = "vm1"
      admin_username = "adminuser"
      admin_password = "CHANGE_THIS_PASSWORD"
    }

    os_profile_windows_config = {
      provision_vm_agent        = true
      enable_automatic_upgrades = true
    }

    storage_os_disk = {
      name              = "osdisk1"
      caching           = "ReadWrite"
      create_option     = "FromImage"
      managed_disk_type = "Standard_LRS"
    }

    storage_image_reference = {
      publisher = "MicrosoftWindowsServer"
      offer     = "WindowsServer"
      sku       = "2019-Datacenter"
      version   = "latest"
    }
  }
}