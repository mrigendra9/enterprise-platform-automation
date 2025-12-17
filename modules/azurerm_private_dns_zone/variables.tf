variable "dns_zones" {
  description = "Private DNS zones."
  type = map(object({
    name    = string
    rg_name = string
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for DNS zones."
  type        = map(string)
  default     = {}
}