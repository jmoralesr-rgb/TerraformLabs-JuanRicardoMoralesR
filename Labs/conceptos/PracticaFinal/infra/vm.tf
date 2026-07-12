resource "azurerm_public_ip" "public_ip" {
  name                = "pip-${terraform.workspace}-final"
  location            = var.res_location
  resource_group_name = var.rg_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = {
    owner = var.tags["owner"]
    Name  = "PublicIP-${terraform.workspace}"
  }
}

resource "azurerm_network_interface" "nic" {
  name                = "nic-${terraform.workspace}-final"
  location            = var.res_location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.public_ip.id
  }

  tags = {
    owner = var.tags["owner"]
    Name  = "NIC-${terraform.workspace}"
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                = "${terraform.workspace}-vm-final"
  resource_group_name = var.rg_name
  location            = var.res_location
  size                = var.vm_size
  admin_username      = "azureuser"

  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.nic.id
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file(pathexpand("~/.ssh/id_rsa.pub"))
  }

  os_disk {
    name                 = "${terraform.workspace}-vm-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = var.image_sku
    version   = "latest"
  }

  tags = {
    Name  = "${terraform.workspace}-vm"
    owner = var.tags["owner"]
  }
}
