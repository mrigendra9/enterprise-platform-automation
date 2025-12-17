variable "route_tables" {
  description = "Map of logical route table keys to route table IDs."
  type        = map(string)
}

variable "route_config" {
  description = "Original route_tables config including routes list."
  type = map(object({
    name   = string
    routes = list(object({
      name                   = string
      address_prefix         = string
      next_hop_type          = string
      next_hop_in_ip_address = optional(string, null)
    }))
  }))
}