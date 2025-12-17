resource "azurerm_private_endpoint" "this" {
  for_each = var.private_endpoints

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  subnet_id           = each.value.subnet_id

  private_service_connection {
    name                           = "${each.value.name}-psc"
    private_connection_resource_id = each.value.target_resource_id
    subresource_names              = each.value.subresource_names
    is_manual_connection           = false
  }

  # DNS zone group for private DNS integration
  dynamic "private_dns_zone_group" {
    for_each = length(each.value.private_dns_zone_keys) > 0 ? [each.value.private_dns_zone_keys] : []
    content {
      name = "${each.value.name}-pdns-group"
      private_dns_zone_ids = [
        for key in private_dns_zone_group.value :
        var.dns_zones[key]
      ]
    }
  }

  tags = local.tags
}