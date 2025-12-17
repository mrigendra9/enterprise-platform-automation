resource "azurerm_user_assigned_identity" "this" {
  for_each = var.identities

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  tags = local.tags
}