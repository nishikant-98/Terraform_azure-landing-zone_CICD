terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
   backend "azurerm" {
    resource_group_name = "b18g94common"
    storage_account_name = "b18g94commonstg"                              # Can be via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "containerb18g94"                               # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "dev.terraform.tfstate"
    
  }
}
provider "azurerm" {
  features {}
}
