resource "azurerm_private_dns_zone_virtual_network_link" "this" {
  for_each = var.links

  name                  = each.value.name
  resource_group_name   = null          # derived from DNS zone, but provider handles
  private_dns_zone_name = null          # same; or you can split out name/rg explicitly

  # Better approach: use DNS zone ID directly (newer provider versions support it)
  private_dns_zone_id   = var.dns_zones[each.value.dns_zone_key]

  virtual_network_id    = each.value.vnet_id
  registration_enabled  = each.value.registration_enabled
}