output "node_pool_ids" {
  description = "Map of logical node pool keys to AKS node pool IDs."
  value       = { for k, v in azurerm_kubernetes_cluster_node_pool.this : k => v.id }
}