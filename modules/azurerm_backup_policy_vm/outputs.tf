output "policy_ids" {
  description = "Map of logical policy keys to VM backup policy IDs."
  value       = { for k, v in azurerm_backup_policy_vm.this : k => v.id }
}