output "diagnostic_setting_ids" {
  description = "Map of logical keys to diagnostic setting IDs."
  value       = { for k, v in azurerm_monitor_diagnostic_setting.this : k => v.id }
}