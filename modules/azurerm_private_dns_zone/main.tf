resource "azurerm_private_dns_zone" "this" {
  for_each = var.dns_zones

  name                = each.value.name
  resource_group_name = each.value.rg_name

  tags = local.tags
}