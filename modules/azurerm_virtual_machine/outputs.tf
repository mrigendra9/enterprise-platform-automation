output "linux_vm_ids" {
  description = "Map of logical keys to Linux VM IDs."
  value       = { for k, v in azurerm_linux_virtual_machine.linux : k => v.id }
}

output "windows_vm_ids" {
  description = "Map of logical keys to Windows VM IDs."
  value       = { for k, v in azurerm_windows_virtual_machine.windows : k => v.id }
}