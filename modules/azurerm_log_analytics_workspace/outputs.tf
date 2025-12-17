output "workspace_ids" {
  description = "Map of logical LAW keys to workspace IDs."
  value       = { for k, v in azurerm_log_analytics_workspace.this : k => v.id }
}

output "workspace_names" {
  description = "Map of logical LAW keys to workspace names."
  value       = { for k, v in azurerm_log_analytics_workspace.this : k => v.name }
}