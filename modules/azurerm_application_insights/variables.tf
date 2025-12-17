variable "appinsights" {
  description = "App Insights configs."
  type = map(object({
    name             = string
    rg_name          = string
    location         = string
    application_type = string
    workspace_key    = string
  }))
}

variable "workspaces" {
  description = "Map of logical LAW keys to workspace IDs."
  type        = map(string)
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for App Insights."
  type        = map(string)
  default     = {}
}