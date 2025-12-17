resource "azurerm_application_insights" "this" {
  for_each = var.appinsights

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  application_type = each.value.application_type
  workspace_id     = var.workspaces[each.value.workspace_key]

  tags = local.tags
}