variable "aks_clusters" {
  description = "AKS clusters configuration map."
  type = map(object({
    name                = string
    rg_name             = string
    location            = string
    dns_prefix          = string
    kubernetes_version  = string
    node_resource_group = string

    default_node_pool = object({
      name                = string
      node_count          = number
      vm_size             = string
      os_disk_size_gb     = number
      max_pods            = number
      enable_auto_scaling = bool
      min_count           = number
      max_count           = number
      mode                = string
    })

    network_profile = object({
      network_plugin     = string
      network_policy     = string
      dns_service_ip     = string
      docker_bridge_cidr = string
      service_cidr       = string
    })

    identity = object({
      type     = string
      uami_ids = list(string)
    })

    acr_attach_keys = list(string)
    vnet_subnet_key = string
  }))
}

variable "subnets" {
  description = "Map of logical subnet keys to subnet IDs (from hub_subnets)."
  type        = map(string)
}

variable "acr_ids" {
  description = "Map of logical ACR keys to ACR IDs (from acr module)."
  type        = map(string)
}

variable "mandatory_tags" {
  description = "Mandatory tags inherited from environment level."
  type        = map(string)
}

variable "extra_tags" {
  description = "Additional tags for AKS clusters."
  type        = map(string)
  default     = {}
}