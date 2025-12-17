variable "subnets" {
  description = "Map of logical subnet keys to subnet IDs."
  type        = map(string)
}

variable "nsgs" {
  description = "Map of logical NSG keys to NSG IDs."
  type        = map(string)
}

variable "nsg_config" {
  description = "Original NSG config including subnet_key to know which NSG attaches where."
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