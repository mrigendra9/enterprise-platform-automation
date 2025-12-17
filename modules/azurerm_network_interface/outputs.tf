output "nic_ids" {
  description = "Map of logical NIC keys to NIC IDs."
  value       = { for k, v in azurerm_network_interface.this : k => v.id }
}