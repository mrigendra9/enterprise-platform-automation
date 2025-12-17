variable "logic_apps" {
  description = "Logic Apps configuration."
  type = map(object({
    name     = string
    rg_name  = string
    location = string
    kind     = string

    identity = object({
      type     = string
      uami_ids = list(string)
    })

    app_settings = map(string)
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for Logic Apps."
  type        = map(string)
  default     = {}
}