resource "azurerm_storage_account" "this" {
  for_each = var.storage_accounts

  name                     = each.value.name
  resource_group_name      = each.value.rg_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
  kind                     = each.value.kind

  allow_blob_public_access  = each.value.allow_blob_public_access
  enable_https_traffic_only = each.value.enable_https_traffic_only

  tags = local.tags
}