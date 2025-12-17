output "appinsights_ids" {
  description = "Map of logical keys to App Insights IDs."
  value       = { for k, v in azurerm_application_insights.this : k => v.id }
}

output "instrumentation_keys" {
  description = "Map of logical keys to App Insights instrumentation keys."
  value       = { for k, v in azurerm_application_insights.this : k => v.instrumentation_key }
}