output "function_app_ids" {
  description = "Map of logical Function keys to Function App IDs."
  value       = { for k, v in azurerm_function_app.this : k => v.id }
}

output "default_hostnames" {
  description = "Map of logical Function keys to default hostnames."
  value       = { for k, v in azurerm_function_app.this : k => v.default_hostname }
}