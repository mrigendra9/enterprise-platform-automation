output "public_ip_ids" {
  description = "Map of logical keys to public IP IDs."
  value       = { for k, v in azurerm_public_ip.this : k => v.id }
}

output "public_ip_addresses" {
  description = "Map of logical keys to public IP addresses."
  value       = { for k, v in azurerm_public_ip.this : k => v.ip_address }
}