output "private_endpoint_ids" {
  description = "Map of logical PE keys to private endpoint IDs."
  value       = { for k, v in azurerm_private_endpoint.this : k => v.id }
}