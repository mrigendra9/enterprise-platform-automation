locals {
  flattened_routes = flatten([
    for rt_key, rt in var.route_config : [
      for r in rt.routes : {
        rt_key                = rt_key
        route_table_id        = var.route_tables[rt_key]
        name                  = r.name
        address_prefix        = r.address_prefix
        next_hop_type         = r.next_hop_type
        next_hop_in_ip        = try(r.next_hop_in_ip_address, null)
      }
    ]
  ])
}

resource "azurerm_route" "this" {
  for_each = {
    for r in local.flattened_routes :
    "${r.rt_key}-${r.name}" => r
  }

  name                   = each.value.name
  resource_group_name    = null # inferred from route_table_id
  route_table_name       = null # azurerm_route doesn't accept ID in older versions;
                                # alternative: define inside route_table or keep route definition in RT module
  address_prefix         = each.value.address_prefix
  next_hop_type          = each.value.next_hop_type
  next_hop_in_ip_address = each.value.next_hop_in_ip
}