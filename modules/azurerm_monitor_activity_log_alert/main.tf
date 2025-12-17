resource "azurerm_monitor_activity_log_alert" "this" {
  for_each = var.activity_log_alerts

  name                = each.value.name
  resource_group_name = each.value.resource_group != "" ? each.value.resource_group : null
  scopes              = each.value.scopes

  description = each.value.description
  severity    = each.value.severity
  enabled     = each.value.enabled

  criteria {
    category       = each.value.category
    operation_name = each.value.operation_name
  }
}