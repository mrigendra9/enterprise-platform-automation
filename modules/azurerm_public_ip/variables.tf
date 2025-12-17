variable "rg_name" {
  description = "Resource group name for public IPs."
  type        = string
}

variable "location" {
  description = "Location for public IPs."
  type        = string
}

variable "public_ips" {
  description = <<EOT
Map of public IP configurations.

Key = logical name (e.g., firewall, bastion, appgw, vpn).

Each object:
- name: resource name
- sku: Basic or Standard
- allocation_method: Static or Dynamic
EOT

  type = map(object({
    name              = string
    sku               = string
    allocation_method = string
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for public IPs."
  type        = map(string)
  default     = {}
}