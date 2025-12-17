resource "azurerm_network_interface_application_security_group_association" "this" {
  for_each = var.asg_nic_associations

  network_interface_id          = each.value.nic_id
  application_security_group_id = var.asgs[each.value.asg_key]
}