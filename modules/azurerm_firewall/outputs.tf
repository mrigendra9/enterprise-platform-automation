output "id" {
  description = "ID of the Azure Firewall."
  value       = azurerm_firewall.this.id
}

output "private_ip" {
  description = "Private IP of the Azure Firewall."
  value       = azurerm_firewall.this.ip_configuration[0].private_ip_address
}