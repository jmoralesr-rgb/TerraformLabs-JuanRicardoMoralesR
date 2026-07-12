output "blob_url" {
  value = azurerm_storage_blob.ssh_key_blob.url
}

output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}