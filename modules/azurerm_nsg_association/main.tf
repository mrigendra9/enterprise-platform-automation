locals {
  subnet_associations = {
    for nsg_key, nsg in var.nsg_config :
    nsg_key => {
      subnet_key = nsg.subnet_key
    }
    if try(nsg.subnet_key, null) != null
  }
}

resource "azurerm_subnet_network_security_group_association" "this" {
  for_each = local.subnet_associations

  subnet_id                 = var.subnets[each.value.subnet_key]
  network_security_group_id = var.nsgs[each.key]
}