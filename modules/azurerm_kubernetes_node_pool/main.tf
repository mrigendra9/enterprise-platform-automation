resource "azurerm_kubernetes_cluster_node_pool" "this" {
  for_each = var.aks_node_pools

  name                  = each.value.name
  kubernetes_cluster_id = var.aks_ids[each.value.aks_key]

  vm_size             = each.value.vm_size
  node_count          = each.value.node_count
  os_disk_size_gb     = each.value.os_disk_size_gb
  max_pods            = each.value.max_pods
  enable_auto_scaling = each.value.enable_auto_scaling
  min_count           = each.value.min_count
  max_count           = each.value.max_count
  mode                = each.value.mode
}