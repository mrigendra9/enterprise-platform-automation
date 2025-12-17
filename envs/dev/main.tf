# LAYER 0 — GOVERNANCE FOUNDATION

module "management_group" {
  source = "../../modules/azurerm_management_group"

  root_management_group_id = var.root_management_group_id
  management_groups        = var.management_group_m2tfvars
}

module "management_group_policy_assignment" {
  source = "../../modules/azurerm_management_group_policy_assignment"

  management_groups_map   = module.management_group.management_group_ids
  policy_assignments      = var.mg_policy_assignment_m2tfvars
}

module "management_group" {
  source = "../../modules/azurerm_management_group"

  root_management_group_id = var.root_management_group_id
  management_groups        = var.management_group_m2tfvars
}

module "management_group_policy_assignment" {
  source = "../../modules/azurerm_management_group_policy_assignment"

  management_groups_map = module.management_group.management_group_ids
  policy_assignments    = var.mg_policy_assignment_m2tfvars
}

module "hub_resource_group" {
  source = "../../modules/azurerm_resource_group"

  name           = var.hub_rg_name
  location       = var.location
  mandatory_tags = local.mandatory_tags
}

module "hub_virtual_network" {
  source = "../../modules/azurerm_virtual_network"

  name           = var.hub_vnet_config.name
  address_space  = var.hub_vnet_config.address_space
  location       = var.location
  rg_name        = module.hub_resource_group.name
  mandatory_tags = local.mandatory_tags
}

module "hub_subnets" {
  source = "../../modules/azurerm_subnet"

  rg_name        = module.hub_resource_group.name
  vnet_name      = module.hub_virtual_network.name
  subnets        = var.hub_subnets_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "hub_route_tables" {
  source = "../../modules/azurerm_route_table"

  rg_name        = module.hub_resource_group.name
  location       = var.location
  route_tables   = var.hub_route_tables_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "hub_routes" {
  source = "../../modules/azurerm_route"

  route_tables = module.hub_route_tables.route_table_ids
  route_config = var.hub_route_tables_m2tfvars
}

module "hub_route_table_associations" {
  source = "../../modules/azurerm_route_table_association"

  subnets              = module.hub_subnets.subnet_ids
  route_tables         = module.hub_route_tables.route_table_ids
  associations_config  = var.hub_route_table_associations_m2tfvars
}

module "hub_public_ips" {
  source = "../../modules/azurerm_public_ip"

  rg_name        = module.hub_resource_group.name
  location       = var.location
  public_ips     = var.hub_public_ips_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "hub_network_watcher" {
  source = "../../modules/azurerm_network_watcher"

  location       = var.location
  rg_name        = module.hub_resource_group.name
  mandatory_tags = local.mandatory_tags
}

module "hub_nsgs" {
  source = "../../modules/azurerm_network_security_group"

  rg_name        = module.hub_resource_group.name
  location       = var.location
  nsgs           = hub_nsgs_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "hub_nsg_subnet_associations" {
  source = "../../modules/azurerm_nsg_association"

  subnets       = module.hub_subnets.subnet_ids
  nsgs          = module.hub_nsgs.nsg_ids
  nsg_config    = var.hub_nsgs_m2tfvars
}

module "hub_asgs" {
  source = "../../modules/azurerm_application_security_group"

  rg_name        = module.hub_resource_group.name
  location       = var.location
  asgs           = var.hub_asgs_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "hub_asg_nic_associations" {
  source = "../../modules/azurerm_asg_association"

  asgs                  = module.hub_asgs.asg_ids
  asg_nic_associations  = var.asg_nic_associations_m2tfvars
}

module "hub_nsg_nic_associations" {
  source = "../../modules/azurerm_nsg_nic_association"

  nsgs                = module.hub_nsgs.nsg_ids
  nsg_nic_associations = var.nsg_nic_associations_m2tfvars
}

module "hub_firewall" {
  source = "../../modules/azurerm_firewall"

  name           = var.firewall_config.name
  rg_name        = module.hub_resource_group.name
  location       = var.location
  subnet_id      = module.hub_subnets.subnet_ids[var.firewall_config.subnet_key]
  public_ip_id   = module.hub_public_ips.public_ip_ids[var.firewall_config.pip_key]
  mandatory_tags = local.mandatory_tags
}

module "vnet_peerings" {
  source = "../../modules/azurerm_vnet_peering"

  peerings = var.vnet_peerings_m2tfvars
}

module "user_assigned_identities" {
  source = "../../modules/azurerm_user_assigned_identity"

  identities     = var.user_assigned_identities_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "custom_role_definitions" {
  source = "../../modules/azurerm_role_definition"

  custom_roles = var.custom_role_definitions_m2tfvars
}

module "role_assignments" {
  source = "../../modules/azurerm_role_assignment"

  role_assignments = var.role_assignments_m2tfvars
}

module "vm_nics" {
  source = "../../modules/azurerm_network_interface"

  vm_nics        = var.vm_nics_m2tfvars
  subnets        = module.hub_subnets.subnet_ids
  nsgs           = module.hub_nsgs.nsg_ids
  asgs           = module.hub_asgs.asg_ids
  mandatory_tags = local.mandatory_tags
}

module "virtual_machines" {
  source = "../../modules/azurerm_virtual_machine"

  vms            = var.virtual_machines_m2tfvars
  nics           = module.vm_nics.nic_ids
  mandatory_tags = local.mandatory_tags
}

module "acr" {
  source = "../../modules/azurerm_container_registry"

  acrs           = var.acr_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "aks_clusters" {
  source = "../../modules/azurerm_kubernetes_cluster"

  aks_clusters   = var.aks_clusters_m2tfvars
  subnets        = module.hub_subnets.subnet_ids
  acr_ids        = module.acr.acr_ids
  mandatory_tags = local.mandatory_tags
}

module "aks_node_pools" {
  source = "../../modules/azurerm_kubernetes_node_pool"

  aks_node_pools = var.aks_node_pools_m2tfvars
  aks_ids        = module.aks_clusters.aks_ids
}

module "storage_accounts" {
  source = "../../modules/azurerm_storage_account"

  storage_accounts = var.storage_accounts_m2tfvars
  mandatory_tags   = local.mandatory_tags
}

module "key_vaults" {
  source = "../../modules/azurerm_key_vault"

  key_vaults     = var.key_vaults_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "private_dns_zones" {
  source = "../../modules/azurerm_private_dns_zone"

  dns_zones      = var.private_dns_zones_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "private_dns_zone_links" {
  source = "../../modules/azurerm_private_dns_zone_link"

  dns_zones = module.private_dns_zones.dns_zone_ids
  links     = var.private_dns_zone_links_m2tfvars
}

module "private_endpoints" {
  source = "../../modules/azurerm_private_endpoint"

  private_endpoints = var.private_endpoints_m2tfvars
  dns_zones        = module.private_dns_zones.dns_zone_ids
  mandatory_tags   = local.mandatory_tags
}

module "app_service_plans" {
  source = "../../modules/azurerm_app_service_plan"

  app_service_plans = var.app_service_plans_m2tfvars
  mandatory_tags    = local.mandatory_tags
}

module "app_services" {
  source = "../../modules/azurerm_app_service"

  app_services    = var.app_services_m2tfvars
  app_service_plans = module.app_service_plans.plan_ids
  mandatory_tags  = local.mandatory_tags
}

module "function_apps" {
  source = "../../modules/azurerm_function_app"

  function_apps     = var.function_apps_m2tfvars
  app_service_plans = module.app_service_plans.plan_ids
  mandatory_tags    = local.mandatory_tags
}

module "logic_apps" {
  source = "../../modules/azurerm_logic_app_workflow"

  logic_apps     = var.logic_apps_m2tfvars
  mandatory_tags = local.mandatory_tags
}

# Reuse existing private endpoint module for app/func/logic PEs
module "app_private_endpoints" {
  source = "../../modules/azurerm_private_endpoint"

  private_endpoints = var.app_private_endpoints_m2tfvars
  dns_zones        = module.private_dns_zones.dns_zone_ids
  mandatory_tags   = local.mandatory_tags
}

module "recovery_services_vaults" {
  source = "../../modules/azurerm_recovery_services_vault"

  vaults         = var.recovery_services_vaults_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "vm_backup_policies" {
  source = "../../modules/azurerm_backup_policy_vm"

  policies = var.vm_backup_policies_m2tfvars
  vault_ids = module.recovery_services_vaults.vault_ids
}

module "vm_backup_protected_items" {
  source = "../../modules/azurerm_backup_protected_vm"

  protected_items = var.vm_backup_protected_items_m2tfvars
  vault_ids       = module.recovery_services_vaults.vault_ids
  policy_ids      = module.vm_backup_policies.policy_ids
}


module "log_analytics_workspaces" {
  source = "../../modules/azurerm_log_analytics_workspace"

  workspaces     = var.log_analytics_workspaces_m2tfvars
  mandatory_tags = local.mandatory_tags
}

module "application_insights" {
  source = "../../modules/azurerm_application_insights"

  appinsights    = var.application_insights_m2tfvars
  workspaces     = module.log_analytics_workspaces.workspace_ids
  mandatory_tags = local.mandatory_tags
}

module "diagnostic_settings" {
  source = "../../modules/azurerm_diagnostic_setting"

  diagnostic_settings = var.diagnostic_settings_m2tfvars
  workspaces          = module.log_analytics_workspaces.workspace_ids
}

module "metric_alerts" {
  source = "../../modules/azurerm_monitor_metric_alert"

  metric_alerts = var.metric_alerts_m2tfvars
}

module "activity_log_alerts" {
  source = "../../modules/azurerm_monitor_activity_log_alert"

  activity_log_alerts = var.activity_log_alerts_m2tfvars
}

module "automation_accounts" {
  source = "../../modules/azurerm_automation_account"

  automation_accounts = automation_accounts_m2tfvars
  mandatory_tags      = local.mandatory_tags
}

module "subscription_budgets" {
  source = "../../modules/azurerm_consumption_budget_subscription"

  budgets = var.subscription_budgets_m2tfvars
}

module "extra_policy_assignments" {
  source = "../../modules/azurerm_policy_assignment"

  policy_assignments = var.extra_policy_assignments_m2tfvars
}