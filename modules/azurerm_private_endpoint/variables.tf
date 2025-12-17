variable "private_endpoints" {
  description = "Private endpoints config."
  type = map(object({
    name                 = string
    rg_name              = string
    location             = string
    subnet_id            = string
    target_resource_id   = string
    subresource_names    = list(string)
    private_dns_zone_keys = list(string)
  }))
}

variable "dns_zones" {
  description = "Map of logical DNS zone keys to DNS zone IDs (from private_dns_zones module)."
  type        = map(string)
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for private endpoints."
  type        = map(string)
  default     = {}
}