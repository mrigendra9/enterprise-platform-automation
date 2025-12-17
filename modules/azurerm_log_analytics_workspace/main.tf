resource "azurerm_log_analytics_workspace" "this" {
  for_each = var.workspaces

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  sku               = each.value.sku
  retention_in_days = each.value.retention_days

  tags = local.tags
}