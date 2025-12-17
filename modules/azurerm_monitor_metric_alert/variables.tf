variable "metric_alerts" {
  description = "Metric alerts configuration."
  type = map(object({
    name                 = string
    resource_id          = string
    scoping_resource_id  = string
    description          = string
    severity             = number
    frequency            = string
    window_size          = string
    enabled              = bool

    criteria = object({
      metric_namespace = string
      metric_name      = string
      aggregation      = string
      operator         = string
      threshold        = number
    })
  }))
}