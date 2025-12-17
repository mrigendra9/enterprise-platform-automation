resource "azurerm_subnet_route_table_association" "this" {
  for_each = var.associations_config

  subnet_id      = var.subnets[each.value.subnet_key]
  route_table_id = var.route_tables[each.value.route_table_key]
}