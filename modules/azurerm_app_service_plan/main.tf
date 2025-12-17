resource "azurerm_app_service_plan" "this" {
  for_each = var.app_service_plans

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  kind = each.value.kind

  sku {
    tier = each.value.sku_tier
    size = each.value.sku_size
  }

  reserved = each.value.reserved

  tags = local.tags
}