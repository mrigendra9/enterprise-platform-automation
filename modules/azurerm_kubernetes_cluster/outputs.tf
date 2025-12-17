output "aks_ids" {
  description = "Map of logical AKS keys to AKS IDs."
  value       = { for k, v in azurerm_kubernetes_cluster.this : k => v.id }
}

output "aks_kube_config" {
  description = "Kube config for each AKS cluster (admin). DO NOT commit to Git."
  sensitive   = true
  value       = {
    for k, v in azurerm_kubernetes_cluster.this :
    k => v.kube_config_raw
  }
}