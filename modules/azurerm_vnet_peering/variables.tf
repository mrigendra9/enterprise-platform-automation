variable "peerings" {
  description = <<EOT
VNet peering configuration map.

Key = logical peering name.

Each object:
- name
- this_vnet_id
- remote_vnet_id
- allow_forwarded_traffic
- allow_gateway_transit
- use_remote_gateways
- allow_virtual_network_access
EOT

  type = map(object({
    name                         = string
    this_vnet_id                 = string
    remote_vnet_id               = string
    allow_forwarded_traffic      = bool
    allow_gateway_transit        = bool
    use_remote_gateways          = bool
    allow_virtual_network_access = bool
  }))
}