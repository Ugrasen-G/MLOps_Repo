
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }
  backend "azurerm" {
    resource_group_name  = "kp1"
    storage_account_name = "krishn20002027"
    container_name       = "container1"
    key                  = "mlops_terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
