variable "storage_accounts" {
  description = "Storage account configs."
  type = map(object({
    name                      = string
    rg_name                   = string
    location                  = string
    account_tier              = string
    account_replication_type  = string
    kind                      = string
    allow_blob_public_access  = bool
    enable_https_traffic_only = bool
  }))
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for storage accounts."
  type        = map(string)
  default     = {}
}