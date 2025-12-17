resource "azurerm_virtual_network_peering" "this" {
  for_each = var.peerings

  name                      = each.value.name
  resource_group_name       = null # inferred via VNet; you can split RG from vnet_id using data or extra inputs if needed
  virtual_network_name      = null # same note as above
  remote_virtual_network_id = each.value.remote_vnet_id

  allow_forwarded_traffic      = each.value.allow_forwarded_traffic
  allow_gateway_transit        = each.value.allow_gateway_transit
  use_remote_gateways          = each.value.use_remote_gateways
  allow_virtual_network_access = each.value.allow_virtual_network_access
}