output "nsg_ids" {
  description = "Map of logical NSG keys to NSG IDs."
  value       = { for k, v in azurerm_network_security_group.this : k => v.id }
}