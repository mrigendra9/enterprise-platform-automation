variable "workspaces" {
  description = "Log Analytics workspace configs."
  type = map(object({
    name           = string
    rg_name        = string
    location       = string
    sku            = string
    retention_days = number
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for workspaces."
  type        = map(string)
  default     = {}
}