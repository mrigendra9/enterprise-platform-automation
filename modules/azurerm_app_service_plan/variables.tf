variable "app_service_plans" {
  description = "App Service Plan configs."
  type = map(object({
    name     = string
    rg_name  = string
    location = string
    kind     = string
    sku_tier = string
    sku_size = string
    reserved = bool
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for ASPs."
  type        = map(string)
  default     = {}
}