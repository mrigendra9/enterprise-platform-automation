resource "azurerm_monitor_metric_alert" "this" {
  for_each = var.metric_alerts

  name                = each.value.name
  resource_group_name = null       # can be derived from scope but often explicitly given; here scope includes RG
  scopes              = [each.value.scoping_resource_id]

  description = each.value.description
  severity    = each.value.severity
  frequency   = each.value.frequency
  window_size = each.value.window_size
  enabled     = each.value.enabled

  criteria {
    metric_namespace = each.value.criteria.metric_namespace
    metric_name      = each.value.criteria.metric_name
    aggregation      = each.value.criteria.aggregation
    operator         = each.value.criteria.operator
    threshold        = each.value.criteria.threshold
  }
}