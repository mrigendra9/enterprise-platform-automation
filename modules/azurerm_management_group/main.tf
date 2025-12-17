resource "azurerm_management_group" "this" {
  for_each = local.management_groups_expanded

  display_name = each.value.display_name

  # parent_mg is either tenant root or we'll extend logic later
  parent_management_group_id = each.value.parent_id
}