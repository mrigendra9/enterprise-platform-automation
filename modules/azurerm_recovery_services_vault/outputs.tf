output "vault_ids" {
  description = "Map of logical RSV keys to Recovery Services Vault IDs."
  value       = { for k, v in azurerm_recovery_services_vault.this : k => v.id }
}