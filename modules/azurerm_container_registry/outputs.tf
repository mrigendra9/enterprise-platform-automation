output "acr_ids" {
  description = "Map of logical ACR keys to ACR IDs."
  value       = { for k, v in azurerm_container_registry.this : k => v.id }
}

output "acr_login_servers" {
  description = "Map of logical ACR keys to login server URLs."
  value       = { for k, v in azurerm_container_registry.this : k => v.login_server }
}