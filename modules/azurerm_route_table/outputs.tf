output "route_table_ids" {
  description = "Map of logical keys to route table IDs."
  value       = { for k, v in azurerm_route_table.this : k => v.id }
}