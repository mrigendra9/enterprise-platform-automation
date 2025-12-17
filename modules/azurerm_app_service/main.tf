resource "azurerm_app_service" "this" {
  for_each = var.app_services

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  app_service_plan_id = var.app_service_plans[each.value.app_service_plan_key]
  https_only          = each.value.https_only

  dynamic "identity" {
    for_each = each.value.identity.type != "" ? [each.value.identity] : []
    content {
      type         = identity.value.type
      identity_ids = identity.value.uami_ids
    }
  }

  app_settings = each.value.app_settings

  dynamic "connection_string" {
    for_each = try(each.value.connection_strings, {})
    content {
      name  = connection_string.value.name
      type  = connection_string.value.type
      value = connection_string.value.value
    }
  }

  tags = local.tags
}