resource "azurerm_automation_account" "this" {
  for_each = var.automation_accounts

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  sku_name            = each.value.sku_name

  dynamic "identity" {
    for_each = each.value.identity.type != "" ? [each.value.identity] : []
    content {
      type         = identity.value.type
      identity_ids = identity.value.uami_ids
    }
  }

  tags = local.tags
}