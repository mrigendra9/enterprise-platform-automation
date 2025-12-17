variable "aks_node_pools" {
  description = "Additional AKS node pools configuration."
  type = map(object({
    aks_key             = string
    name                = string
    node_count          = number
    vm_size             = string
    os_disk_size_gb     = number
    max_pods            = number
    enable_auto_scaling = bool
    min_count           = number
    max_count           = number
    mode                = string
  }))
}

variable "aks_ids" {
  description = "Map of logical AKS keys to AKS IDs (from aks_clusters module)."
  type        = map(string)
}