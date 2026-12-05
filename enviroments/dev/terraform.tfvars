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
    address_space = ["10.0.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    name             = "subnet1"
    address_prefixes = ["10.0.1.0/24"]
  }
}

nic = {
  nic1 = {
    name = "nic1"
  }
}

pip = {
  pip1 = {
    name              = "pip1"
    allocation_method = "Static"
  }
}

nsg = {
  nsg1 = {
    name = "nsg1"
  }
}

vm = {
  vm1 = {
    name = "vm1"
    vm_size = "Standard_B1s"

    delete_os_disk_on_termination   = true
    delete_data_disks_on_termination = true

    os_profile = {
      computer_name  = "vm1"
      admin_username = "adminuser"
      admin_password = "CHANGE_THIS_PASSWORD"
    }

    os_profile_windows_config = {
      provision_vm_agent       = true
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