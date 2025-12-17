variable "acrs" {
  description = <<EOT
Azure Container Registries configuration.

Key = logical ACR key.

Each object:
- name
- rg_name
- location
- sku
- admin_enabled
EOT

  type = map(object({
    name          = string
    rg_name       = string
    location      = string
    sku           = string
    admin_enabled = bool
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for ACR."
  type        = map(string)
  default     = {}
}