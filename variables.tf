variable "resource_group_name" {
  default = "rahul-rg"
}

variable "location" {
  default = "eastus"
}

variable "vnet_name" {
  default = "rahul-vnet"
}

variable "subnet_name" {
  default = "rahul-subnet"
}

variable "vm_size" {
  default = "Standard_B1s"
}

variable "admin_username" {
  default = "azureuser"
}

variable "os_disk_type" {
  default = "Standard_LRS"
}

variable "tags" {
  type = map(string)
  default = {
    environment = "dev"
    project     = "terraform-modular"
  }
}
