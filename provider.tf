terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=4.1.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "jenny1"
    storage_account_name = "jennystg1"
    container_name       = "jennystcg1"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "f6b8131c-39f3-4a97-a3ed-ca201f65b554"
}
