variable "name" {
  description = "Name of the virtual network."
  type        = string
}

variable "address_space" {
  description = "Address space for the VNet."
  type        = list(string)
}

variable "location" {
  description = "Azure region for the VNet."
  type        = string
}

variable "rg_name" {
  description = "Resource group name where VNet will be created."
  type        = string
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for this VNet."
  type        = map(string)
  default     = {}
}