resource "azurerm_container_registry" "this" {
  for_each = var.acrs

  name                = each.value.name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  sku                 = each.value.sku
  admin_enabled       = each.value.admin_enabled

  tags = local.tags
}