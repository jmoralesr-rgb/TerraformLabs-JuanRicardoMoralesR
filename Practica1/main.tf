resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_sensitive_file" "private_key" {
  filename        = var.key_name
  content         = tls_private_key.ssh_key.private_key_pem
  file_permission = "0600"
}

resource "azurerm_resource_group" "rg" {
  name     = "practica1-resources"
  location = "Central US"
}

resource "azurerm_storage_account" "storage" {
  name                     = "practica1ricardo2026"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "container" {
  name                  = var.container_name
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "private"
}

resource "azurerm_storage_blob" "ssh_key_blob" {
  name                   = var.key_name
  storage_account_name   = azurerm_storage_account.storage.name
  storage_container_name = azurerm_storage_container.container.name
  type                   = "Block"
  source                 = local_sensitive_file.private_key.filename
}

resource "azurerm_virtual_network" "vnet" {
  name                = "lab-${var.student_name}"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}