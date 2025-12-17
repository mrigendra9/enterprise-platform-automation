output "logic_app_ids" {
  description = "Map of logical Logic App keys to Logic App IDs."
  value       = { for k, v in azurerm_logic_app_workflow.this : k => v.id }
}