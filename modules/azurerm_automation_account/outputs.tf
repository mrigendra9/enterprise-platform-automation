output "automation_account_ids" {
  description = "Map of logical keys to Automation Account IDs."
  value       = { for k, v in azurerm_automation_account.this : k => v.id }
}