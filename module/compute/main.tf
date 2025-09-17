variable "resource_group_name" {}
variable "location" {}
variable "vm_size" {}
variable "admin_username" {}
variable "os_disk_type" {}
variable "network_interface_id" {}
variable "tags" {
  type    = map(string)
  default = {}
}
resource "tls_private_key" "ssh" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "private_key" {
  content         = tls_private_key.ssh.private_key_pem
  filename        = "${path.module}/ssh_key.pem"
  file_permission = "0600"
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                = "ubuntu-vm-rahul"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username
  network_interface_ids = [var.network_interface_id]

  admin_ssh_key {
    username   = var.admin_username
    public_key = tls_private_key.ssh.public_key_openssh
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.os_disk_type
  }

  source_image_id = "/subscriptions/92da1ef1-5469-4659-88df-e91ab8b5c0e0/resourceGroups/shared-images-rg/providers/Microsoft.Compute/galleries/amdocs_os_images/images/ubuntu22.041.Gen2/versions/1.0.0"

  tags = var.tags
}