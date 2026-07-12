resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-${terraform.workspace}-final"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = [var.vnet_cidr]

  tags = {
    owner = var.tags["owner"]
    Name  = "VNet-${terraform.workspace}"
  }
}

resource "azurerm_subnet" "subnet" {
  name                 = "subnet-${terraform.workspace}-final"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.subnet_cidr]
}
