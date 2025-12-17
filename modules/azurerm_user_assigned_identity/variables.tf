variable "identities" {
  description = <<EOT
User Assigned Managed Identities to create.

Key = logical identity key.

Each object:
- name: identity name
- rg_name: target resource group name
- location: Azure region
EOT

  type = map(object({
    name     = string
    rg_name  = string
    location = string
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for identities."
  type        = map(string)
  default     = {}
}