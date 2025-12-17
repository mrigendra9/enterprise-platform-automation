output "role_assignment_ids" {
  description = "Map of logical assignment keys to role assignment IDs."
  value       = { for k, v in azurerm_role_assignment.this : k => v.id }
}