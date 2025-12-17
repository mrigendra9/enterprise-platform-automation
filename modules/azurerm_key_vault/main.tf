resource "azurerm_key_vault" "this" {
  for_each = var.key_vaults

  name                        = each.value.name
  location                    = each.value.location
  resource_group_name         = each.value.rg_name
  tenant_id                   = each.value.tenant_id
  sku_name                    = each.value.sku_name
  purge_protection_enabled    = each.value.purge_protection_enabled
  soft_delete_retention_days  = each.value.soft_delete_retention_days
  public_network_access_enabled = each.value.public_network_access_enabled

  # Access policies intentionally not handled here
  # You can manage via separate module or RBAC-only model

  tags = local.tags
}