output "budget_ids" {
  description = "Map of logical budget keys to budget IDs."
  value       = { for k, v in azurerm_consumption_budget_subscription.this : k => v.id }
}