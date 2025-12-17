resource "azurerm_logic_app_workflow" "this" {
  for_each = var.logic_apps

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  # kind is not always required for workflow; keeping as descriptive metadata
  tags = local.tags
}