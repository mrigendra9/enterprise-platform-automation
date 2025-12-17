output "activity_log_alert_ids" {
  description = "Map of logical keys to activity log alert IDs."
  value       = { for k, v in azurerm_monitor_activity_log_alert.this : k => v.id }
}