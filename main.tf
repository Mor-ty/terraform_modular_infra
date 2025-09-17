terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=3.0.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">=3.5.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "15cb3ee3-c143-4893-83fd-09a6efa7b01f"
}

module "resource_group" {
  source              = "./modules/resource_group"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

module "network" {
  source              = "./modules/network"
  resource_group_name = module.resource_group.name
  location            = var.location
  vnet_name           = var.vnet_name
  subnet_name         = var.subnet_name
  tags                = var.tags
}

module "compute" {
  source               = "./modules/compute"
  resource_group_name  = module.resource_group.name
  location             = var.location
  admin_username       = var.admin_username
  vm_size              = var.vm_size
  os_disk_type         = var.os_disk_type
  network_interface_id = module.network.nic_id
  tags                 = var.tags
}
