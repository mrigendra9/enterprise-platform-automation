variable "diagnostic_settings" {
  description = "Diagnostic settings configs."
  type = map(object({
    name               = string
    target_resource_id = string
    workspace_key      = string
    log_categories     = list(string)
    metric_categories  = list(string)
  }))
}

variable "workspaces" {
  description = "Map of logical LAW keys to workspace IDs."
  type        = map(string)
}