output "app_service_ids" {
  description = "Map of logical Web App keys to App Service IDs."
  value       = { for k, v in azurerm_app_service.this : k => v.id }
}

output "default_hostnames" {
  description = "Map of logical Web App keys to default hostnames."
  value       = { for k, v in azurerm_app_service.this : k => v.default_site_hostname }
}