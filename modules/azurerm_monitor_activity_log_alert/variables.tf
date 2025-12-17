variable "activity_log_alerts" {
  description = "Activity Log alerts configuration."
  type = map(object({
    name        = string
    scopes      = list(string)
    description = string
    severity    = number
    enabled     = bool
    category        = string
    operation_name  = string
    resource_group  = string
  }))
}