resource "azurerm_kubernetes_cluster" "this" {
  for_each = var.aks_clusters

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  dns_prefix          = each.value.dns_prefix

  kubernetes_version = each.value.kubernetes_version != "" ? each.value.kubernetes_version : null

  node_resource_group = each.value.node_resource_group

  default_node_pool {
    name                = each.value.default_node_pool.name
    vm_size             = each.value.default_node_pool.vm_size
    node_count          = each.value.default_node_pool.node_count
    os_disk_size_gb     = each.value.default_node_pool.os_disk_size_gb
    max_pods            = each.value.default_node_pool.max_pods
    enable_auto_scaling = each.value.default_node_pool.enable_auto_scaling
    min_count           = each.value.default_node_pool.min_count
    max_count           = each.value.default_node_pool.max_count
    mode                = each.value.default_node_pool.mode
    vnet_subnet_id      = var.subnets[each.value.vnet_subnet_key]
  }

  network_profile {
    network_plugin     = each.value.network_profile.network_plugin
    network_policy     = each.value.network_profile.network_policy
    dns_service_ip     = each.value.network_profile.dns_service_ip
    docker_bridge_cidr = each.value.network_profile.docker_bridge_cidr
    service_cidr       = each.value.network_profile.service_cidr
  }

  dynamic "identity" {
    for_each = each.value.identity.type != "" ? [each.value.identity] : []
    content {
      type         = identity.value.type
      identity_ids = identity.value.uami_ids
    }
  }

  tags = local.tags

  # Attach ACRs for image pulls (UAMI/AKS SP must have AcrPull role)
  lifecycle {
    ignore_changes = [
      # often system-managed fields
      identity[0].principal_id,
      identity[0].tenant_id,
    ]
  }
}