output "metric_alert_ids" {
  description = "Map of logical keys to metric alert IDs."
  value       = { for k, v in azurerm_monitor_metric_alert.this : k => v.id }
}