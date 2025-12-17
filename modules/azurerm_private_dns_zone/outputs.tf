output "dns_zone_ids" {
  description = "Map of logical DNS zone keys to DNS zone IDs."
  value       = { for k, v in azurerm_private_dns_zone.this : k => v.id }
}