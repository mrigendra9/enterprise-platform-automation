output "storage_ids" {
  description = "Map of logical keys to storage account IDs."
  value       = { for k, v in azurerm_storage_account.this : k => v.id }
}

output "storage_primary_endpoints" {
  description = "Map of logical keys to storage primary endpoints."
  value       = { for k, v in azurerm_storage_account.this : k => v.primary_blob_endpoint }
}