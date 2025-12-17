resource "azurerm_recovery_services_vault" "this" {
  for_each = var.vaults

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  sku                 = each.value.sku

  soft_delete_enabled = each.value.soft_delete_enabled

  tags = local.tags
}