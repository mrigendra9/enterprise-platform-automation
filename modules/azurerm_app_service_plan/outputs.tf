output "plan_ids" {
  description = "Map of logical ASP keys to ASP IDs."
  value       = { for k, v in azurerm_app_service_plan.this : k => v.id }
}