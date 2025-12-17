resource "azurerm_policy_assignment" "this" {
  for_each = var.policy_assignments

  name                 = each.value.name
  scope                = each.value.scope
  policy_definition_id = each.value.policy_definition_id

  display_name     = each.value.display_name
  description      = each.value.description
  enforcement_mode = each.value.enforcement_mode

  dynamic "parameters" {
    for_each = length(each.value.parameters) > 0 ? [each.value.parameters] : []
    content {
      content = jsonencode(parameters.value)
    }
  }
}