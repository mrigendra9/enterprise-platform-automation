variable "asgs" {
  description = "Map of logical ASG keys to ASG IDs."
  type        = map(string)
}

variable "asg_nic_associations" {
  description = <<EOT
ASG to NIC associations.

Key = logical association name.

Each object:
- asg_key: logical ASG key
- nic_id: NIC ID
EOT

  type = map(object({
    asg_key = string
    nic_id  = string
  }))
}