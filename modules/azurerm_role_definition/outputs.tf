output "role_definition_ids" {
  description = "Map of logical role keys to custom role definition IDs."
  value       = { for k, v in azurerm_role_definition.this : k => v.role_definition_id }
}