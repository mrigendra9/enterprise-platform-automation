variable "nsgs" {
  description = "Map of logical NSG keys to NSG IDs."
  type        = map(string)
}

variable "nsg_nic_associations" {
  description = <<EOT
NSG to NIC associations.

Key = logical association name.

Each object:
- nsg_key: logical NSG key
- nic_id: NIC ID
EOT

  type = map(object({
    nsg_key = string
    nic_id  = string
  }))
}