output "key_vault_ids" {
  description = "Map of logical KV keys to Key Vault IDs."
  value       = { for k, v in azurerm_key_vault.this : k => v.id }
}

output "key_vault_uris" {
  description = "Map of logical KV keys to Vault URIs."
  value       = { for k, v in azurerm_key_vault.this : k => v.vault_uri }
}