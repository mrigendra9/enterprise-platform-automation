resource "azurerm_route_table" "this" {
  for_each = var.route_tables

  name                = each.value.name
  location            = var.location
  resource_group_name = var.rg_name

  tags = local.tags
}