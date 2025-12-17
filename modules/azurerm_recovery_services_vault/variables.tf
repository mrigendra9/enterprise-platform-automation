variable "vaults" {
  description = "Recovery Services Vault configs."
  type = map(object({
    name                = string
    rg_name             = string
    location            = string
    sku                 = string
    soft_delete_enabled = bool
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for RSV."
  type        = map(string)
  default     = {}
}