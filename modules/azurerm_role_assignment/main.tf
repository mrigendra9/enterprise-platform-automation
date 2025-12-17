resource "azurerm_role_assignment" "this" {
  for_each = var.role_assignments

  scope                = each.value.scope
  role_definition_id   = each.value.role_definition_id
  principal_id         = each.value.principal_id
  principal_type       = "ServicePrincipal" # Optional: can be User, Group, etc., or omit to auto-detect

  # Block duplicate creation on same principal/scope/role in some cases
  depends_on = []
}