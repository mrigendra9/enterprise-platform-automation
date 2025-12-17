resource "azurerm_role_definition" "this" {
  for_each = var.custom_roles

  name        = each.value.name
  scope       = each.value.scope
  description = each.value.description

  permissions {
    actions     = flatten([for p in each.value.permissions : p.actions])
    not_actions = flatten([for p in each.value.permissions : p.not_actions])
  }

  # assignable_scopes restrict where this role can be used
  assignable_scopes = [each.value.scope]
}