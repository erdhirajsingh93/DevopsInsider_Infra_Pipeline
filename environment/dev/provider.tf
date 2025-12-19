terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.49.0"
    }
  }
required_version = "1.14.2"

  backend "azurerm" {
    resource_group_name = "backendrg"
    storage_account_name = "insiderbackendstg"
    container_name = "dhirajbackend"
    key = "dev1.tfstate"
    
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}