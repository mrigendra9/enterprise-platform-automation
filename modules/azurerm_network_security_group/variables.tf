variable "rg_name" {
  description = "Resource group name where NSGs will be created."
  type        = string
}

variable "location" {
  description = "Location for NSGs."
  type        = string
}

variable "nsgs" {
  description = <<EOT
Map of NSG configs.

Key = logical NSG key.

Each object:
- name: NSG name
- subnet_key: logical subnet key (used only for association module)
- rules: list of NSG rules
EOT
  type = map(object({
    name       = string
    subnet_key = optional(string, null)
    rules = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for NSGs."
  type        = map(string)
  default     = {}
}