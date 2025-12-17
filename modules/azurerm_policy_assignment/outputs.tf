output "policy_assignment_ids" {
  description = "Map of logical policy assignment keys to IDs."
  value       = { for k, v in azurerm_policy_assignment.this : k => v.id }
}