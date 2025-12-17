variable "vm_nics" {
  description = <<EOT
Network Interfaces configuration.

Key = logical NIC key.

Each object:
- name
- rg_name
- location
- subnet_key
- private_ip_allocation
- nsg_key (optional)
- asg_keys (optional)
EOT

  type = map(object({
    name                  = string
    rg_name               = string
    location              = string
    subnet_key            = string
    private_ip_allocation = string
    nsg_key               = optional(string, null)
    asg_keys              = optional(list(string), [])
  }))
}

variable "subnets" {
  description = "Map of logical subnet keys to subnet IDs (from hub_subnets module)."
  type        = map(string)
}

variable "nsgs" {
  description = "Map of logical NSG keys to NSG IDs (from hub_nsgs module)."
  type        = map(string)
}

variable "asgs" {
  description = "Map of logical ASG keys to ASG IDs (from hub_asgs module)."
  type        = map(string)
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags to apply to NICs."
  type        = map(string)
  default     = {}
}