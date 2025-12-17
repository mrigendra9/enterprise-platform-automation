output "subnet_ids" {
  description = "Map of logical subnet keys to subnet IDs."
  value       = { for k, v in azurerm_subnet.this : k => v.id }
}

output "subnet_names" {
  description = "Map of logical subnet keys to subnet names."
  value       = { for k, v in azurerm_subnet.this : k => v.name }
}