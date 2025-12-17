output "identity_ids" {
  description = "Map of logical identity keys to identity IDs."
  value       = { for k, v in azurerm_user_assigned_identity.this : k => v.id }
}

output "principal_ids" {
  description = "Map of logical identity keys to principal IDs."
  value       = { for k, v in azurerm_user_assigned_identity.this : k => v.principal_id }
}

output "client_ids" {
  description = "Map of logical identity keys to client IDs."
  value       = { for k, v in azurerm_user_assigned_identity.this : k => v.client_id }
}