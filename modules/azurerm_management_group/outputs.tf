output "management_group_ids" {
  description = "Map of logical keys to Management Group IDs."
  value       = { for k, v in azurerm_management_group.this : k => v.id }
}

output "management_group_names" {
  description = "Map of logical keys to Management Group display names."
  value       = { for k, v in azurerm_management_group.this : k => v.display_name }
}