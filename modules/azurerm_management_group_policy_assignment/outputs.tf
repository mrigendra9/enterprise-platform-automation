output "policy_assignment_ids" {
  description = "Map of logical keys to Management Group Policy Assignment IDs."
  value       = { for k, v in azurerm_management_group_policy_assignment.this : k => v.id }
}