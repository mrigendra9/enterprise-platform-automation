resource "azurerm_function_app" "this" {
  for_each = var.function_apps

  name                       = each.value.name
  location                   = each.value.location
  resource_group_name        = each.value.rg_name
  app_service_plan_id        = var.app_service_plans[each.value.app_service_plan_key]
  storage_account_id         = each.value.storage_account_id
  storage_account_access_key = null # recommend using managed identity + KV secrets later
  https_only                 = each.value.https_only

  version = "~4"

  dynamic "identity" {
    for_each = each.value.identity.type != "" ? [each.value.identity] : []
    content {
      type         = identity.value.type
      identity_ids = identity.value.uami_ids
    }
  }

  app_settings = merge(
    {
      "FUNCTIONS_WORKER_RUNTIME" = each.value.runtime_stack
    },
    each.value.app_settings
  )

  tags = local.tags
}