variable "dns_zones" {
  description = "Map of logical DNS zone keys to DNS zone IDs (from private_dns_zones module)."
  type        = map(string)
}

variable "links" {
  description = "DNS zone links to VNets."
  type = map(object({
    name                 = string
    dns_zone_key         = string
    vnet_id              = string
    registration_enabled = bool
  }))
}