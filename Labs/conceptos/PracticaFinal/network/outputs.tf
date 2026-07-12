output "rg_name" {
  description = "Nombre del Resource Group"
  value       = azurerm_resource_group.rg.name
}

output "subnet_id" {
  description = "ID de la subnet"
  value       = azurerm_subnet.subnet.id
}
