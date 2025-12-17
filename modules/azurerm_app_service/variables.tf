variable "app_services" {
  description = "App Services (Web Apps) configuration."
  type = map(object({
    name                 = string
    rg_name              = string
    location             = string
    app_service_plan_key = string
    https_only           = bool

    identity = object({
      type     = string
      uami_ids = list(string)
    })

    app_settings       = map(string)
    connection_strings = optional(map(object({
      name  = string
      type  = string
      value = string
    })), {})
  }))
}

variable "app_service_plans" {
  description = "Map of logical ASP keys to ASP IDs (from app_service_plans module)."
  type        = map(string)
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for Web Apps."
  type        = map(string)
  default     = {}
}