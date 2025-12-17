variable "rg_name" {
  description = "Resource group name for route tables."
  type        = string
}

variable "location" {
  description = "Location for route tables."
  type        = string
}

variable "route_tables" {
  description = "Map of route tables to create."
  type = map(object({
    name   = string
    routes = list(object({
      name                   = string
      address_prefix         = string
      next_hop_type          = string
      next_hop_in_ip_address = optional(string, null)
    }))
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for route tables."
  type        = map(string)
  default     = {}
}