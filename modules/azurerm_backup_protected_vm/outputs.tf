output "protected_vm_ids" {
  description = "Map of logical keys to protected VM resource IDs."
  value       = { for k, v in azurerm_backup_protected_vm.this : k => v.id }
}