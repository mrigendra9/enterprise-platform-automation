output "asg_ids" {
  description = "Map of logical ASG keys to ASG IDs."
  value       = { for k, v in azurerm_application_security_group.this : k => v.id }
}