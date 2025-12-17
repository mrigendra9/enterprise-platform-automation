resource "azurerm_network_interface_security_group_association" "this" {
  for_each = var.nsg_nic_associations

  network_interface_id      = each.value.nic_id
  network_security_group_id = var.nsgs[each.value.nsg_key]
}