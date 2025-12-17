variable "automation_accounts" {
  description = "Automation Accounts configs."
  type = map(object({
    name     = string
    rg_name  = string
    location = string
    sku_name = string

    identity = object({
      type     = string
      uami_ids = list(string)
    })
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for Automation Accounts."
  type        = map(string)
  default     = {}
}