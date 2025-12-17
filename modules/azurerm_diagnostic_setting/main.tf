resource "azurerm_monitor_diagnostic_setting" "this" {
  for_each = var.diagnostic_settings

  name               = each.value.name
  target_resource_id = each.value.target_resource_id
  log_analytics_workspace_id = var.workspaces[each.value.workspace_key]

  dynamic "log" {
    for_each = each.value.log_categories
    content {
      category = log.value
      enabled  = true

      retention_policy {
        enabled = false
        days    = 0
      }
    }
  }

  dynamic "metric" {
    for_each = each.value.metric_categories
    content {
      category = metric.value
      enabled  = true

      retention_policy {
        enabled = false
        days    = 0
      }
    }
  }
}