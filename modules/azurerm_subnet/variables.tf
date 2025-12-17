variable "rg_name" {
  description = "Resource group name of the VNet."
  type        = string
}

variable "vnet_name" {
  description = "Name of the VNet."
  type        = string
}

variable "subnets" {
  description = "Map of logical subnet configs."
  type = map(object({
    name           = string
    address_prefix = string
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags to apply on subnets (if supported)."
  type        = map(string)
  default     = {}
}