resource "azurerm_management_group_policy_assignment" "this" {
  for_each = local.policy_assignments_resolved

  name                 = each.key
  display_name         = each.value.display_name
  management_group_id  = each.value.mg_id
  policy_definition_id = each.value.policy_definition_id
  description          = each.value.description
  enforcement_mode     = each.value.enforcement_mode

  # Only set parameters block if there are parameters
  dynamic "parameters" {
    for_each = length(each.value.parameters) > 0 ? [each.value.parameters] : []
    content {
      # azurerm expects a JSON string
      content = jsonencode(parameters.value)
    }
  }
}