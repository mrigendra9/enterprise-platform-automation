variable "key_vaults" {
  description = "Key Vault configuration map."
  type = map(object({
    name                         = string
    rg_name                      = string
    location                     = string
    sku_name                     = string
    tenant_id                    = string
    purge_protection_enabled     = bool
    soft_delete_retention_days   = number
    public_network_access_enabled = bool
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for Key Vault."
  type        = map(string)
  default     = {}
}