output "id" {
  description = "ID of the VNet."
  value       = azurerm_virtual_network.this.id
}

output "name" {
  description = "Name of the VNet."
  value       = azurerm_virtual_network.this.name
}