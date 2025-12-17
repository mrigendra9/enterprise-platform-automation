variable "environment" {
  description = "Environment name (e.g. dev, qa, prod)."
  type        = string
}

variable "owner" {
  description = "Default owner tag value for resources in this environment."
  type        = string
}

variable "cost_center" {
  description = "Default cost center tag for this environment."
  type        = string
}

variable "root_management_group_id" {
  description = "ID of the Tenant Root Management Group, e.g. /providers/Microsoft.Management/managementGroups/<rootId>."
  type        = string
}

variable "management_group_m2tfvars" {
  description = <<EOT
Management Group hierarchy definitions.

Key = logical name (e.g., platform, landing_zones, sandbox).
Each object:
- display_name: Friendly name
- parent_key:   Logical key of parent MG (or null for root-level under tenant root)
EOT

  type = map(object({
    display_name = string
    parent_key   = string      # can be "" or "root" for attaching to root
  }))
}

variable "mg_policy_assignment_m2tfvars" {
  description = <<EOT
Policy assignments at Management Group scope.

Key = logical name (e.g., enforce_tags_platform).

Each object:
- mg_key: logical management group key defined in management_group_m2tfvars
- policy_definition_id: ID of the built-in or custom policy definition
- display_name: Friendly name of the assignment
- description: Optional description
- parameters: Optional map of parameters (will be JSON-encoded)
- enforcement_mode: Default or DoNotEnforce
EOT

  type = map(object({
    mg_key              = string
    policy_definition_id = string
    display_name        = string
    description         = optional(string, null)
    parameters          = optional(map(any), {})
    enforcement_mode    = optional(string, "Default")
  }))
}
# Already existing (from Layer 0)
variable "environment" {
  description = "Environment name (e.g. dev, qa, prod)."
  type        = string
}

variable "owner" {
  description = "Default owner tag value for resources in this environment."
  type        = string
}

variable "cost_center" {
  description = "Default cost center tag for this environment."
  type        = string
}

variable "root_management_group_id" {
  description = "ID of the Tenant Root Management Group."
  type        = string
}

variable "management_group_m2tfvars" {
  description = "Management Group hierarchy definitions."
  type = map(object({
    display_name = string
    parent_key   = string
  }))
}

variable "mg_policy_assignment_m2tfvars" {
  description = "Policy assignments at Management Group scope."
  type = map(object({
    mg_key               = string
    policy_definition_id = string
    display_name         = string
    description          = optional(string, null)
    parameters           = optional(map(any), {})
    enforcement_mode     = optional(string, "Default")
  }))
}

# ===================== LAYER 1 VARIABLES =====================

variable "location" {
  description = "Primary Azure region for hub resources."
  type        = string
}

variable "hub_rg_name" {
  description = "Name of the hub resource group."
  type        = string
}

variable "hub_vnet_config" {
  description = <<EOT
Hub VNet configuration.

Example:
{
  name          = "vnet-hub-dev"
  address_space = ["10.0.0.0/16"]
}
EOT
  type = object({
    name          = string
    address_space = list(string)
  })
}

variable "hub_subnets_m2tfvars" {
  description = <<EOT
Subnets to create in the hub VNet.

Key = logical subnet name (e.g. firewall, gateway, shared, bastion).

Each object:
- name: actual subnet name
- address_prefix: CIDR
EOT
  type = map(object({
    name           = string
    address_prefix = string
  }))
}

variable "hub_route_tables_m2tfvars" {
  description = <<EOT
Route tables for hub.

Key = logical rt name (e.g. hub-default, hub-fw).

Each object:
- name: route table name
- routes: list of routes (destination, next hop)
EOT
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

variable "hub_route_table_associations_m2tfvars" {
  description = <<EOT
Association between subnets and route tables.

Key = logical association name.

Each object:
- subnet_key: logical key from hub_subnets_m2tfvars
- route_table_key: logical key from hub_route_tables_m2tfvars
EOT
  type = map(object({
    subnet_key       = string
    route_table_key  = string
  }))
}

variable "hub_public_ips_m2tfvars" {
  description = <<EOT
Public IPs to create in hub RG.

Key = logical name (e.g. firewall, appgw, bastion, vpn).

Each object:
- name: PIP resource name
- sku: Basic or Standard
- allocation_method: Static or Dynamic
EOT
  type = map(object({
    name              = string
    sku               = string
    allocation_method = string
  }))
}

# ========== LAYER 2 VARIABLES ==========

variable "hub_nsgs_m2tfvars" {
  description = <<EOT
NSGs to create in hub RG.

Key = logical NSG key (e.g., hub_shared, hub_gateway).

Each object:
- name: NSG name
- subnet_key: optional logical subnet key (for auto-association)
- rules: list of NSG rules
EOT

  type = map(object({
    name       = string
    subnet_key = optional(string, null)
    rules = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
}

variable "hub_asgs_m2tfvars" {
  description = <<EOT
Application Security Groups to create.

Key = logical ASG key (e.g., web, app, db).

Each object:
- name: ASG name
EOT

  type = map(object({
    name = string
  }))
}

variable "asg_nic_associations_m2tfvars" {
  description = <<EOT
ASG <-> NIC association plan.

Key = logical association name.

Each object:
- asg_key: logical key from hub_asgs_m2tfvars
- nic_id: NIC ID (provided by higher layer when you wire VMs)
EOT

  type = map(object({
    asg_key = string
    nic_id  = string
  }))
}

variable "nsg_nic_associations_m2tfvars" {
  description = <<EOT
NSG <-> NIC association plan.

Key = logical association name.

Each object:
- nsg_key: logical key from hub_nsgs_m2tfvars
- nic_id: NIC ID
EOT

  type = map(object({
    nsg_key = string
    nic_id  = string
  }))
}

variable "vnet_peerings_m2tfvars" {
  description = <<EOT
VNet peering definitions.

Key = logical peering name.

Each object:
- name: peering resource name
- this_vnet_id: ID of first VNet
- remote_vnet_id: ID of second VNet
- allow_forwarded_traffic, etc: booleans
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

variable "firewall_config" {
  description = <<EOT
Azure Firewall configuration.

- name: Firewall name
- subnet_key: logical subnet key where firewall will reside (AzureFirewallSubnet)
- pip_key: logical key from hub_public_ips_m2tfvars
EOT

  type = object({
    name       = string
    subnet_key = string
    pip_key    = string
  })
}

variable "user_assigned_identities_m2tfvars" {
  description = <<EOT
User Assigned Managed Identities to create.

Key = logical identity key.

Each object:
- name: UAMI name
- rg_name: resource group where identity will be created
- location: Azure region
EOT

  type = map(object({
    name     = string
    rg_name  = string
    location = string
  }))
}

variable "custom_role_definitions_m2tfvars" {
  description = <<EOT
Custom Role Definitions.

Key = logical role key.

Each object:
- name: role display name
- description: role description
- scope: base scope for the role definition (e.g. subscription ID or MG ID)
- permissions: list of permission sets (actions, not_actions)
EOT

  type = map(object({
    name        = string
    description = string
    scope       = string
    permissions = list(object({
      actions     = list(string)
      not_actions = list(string)
    }))
  }))
}

variable "role_assignments_m2tfvars" {
  description = <<EOT
Role assignments at various scopes.

Key = logical assignment key.

Each object:
- principal_id: objectId of user/group/service principal/managed identity
- role_definition_id: ID of built-in or custom role
- scope: assignment scope (subscription, RG, resource, MG)
EOT

  type = map(object({
    principal_id       = string
    role_definition_id = string
    scope              = string
  }))
}

variable "vm_nics_m2tfvars" {
  description = <<EOT
Network Interfaces (NICs) to create for VMs.

Key = logical NIC key (e.g., vm1, vm2-web, vm2-db).

Each object:
- name: NIC name
- rg_name: target resource group
- location: Azure region
- subnet_key: logical subnet key from hub_subnets_m2tfvars
- private_ip_allocation: Static or Dynamic
- nsg_key: optional logical NSG key (if you want NSG at NIC level)
- asg_keys: optional list of logical ASG keys (for ASG association)
EOT

  type = map(object({
    name                 = string
    rg_name              = string
    location             = string
    subnet_key           = string
    private_ip_allocation = string
    nsg_key              = optional(string, null)
    asg_keys             = optional(list(string), [])
  }))
}

variable "virtual_machines_m2tfvars" {
  description = <<EOT
Virtual Machines to create.

Key = logical VM key.

Each object:
- name: VM name
- rg_name: target resource group
- location: Azure region
- size: VM SKU
- nic_keys: list of logical NIC keys from vm_nics_m2tfvars
- admin_username: local admin user (for test; production me use keyvault/secret)
- os_type: "linux" or "windows"
- source_image_reference: object for publisher/offer/sku/version
- os_disk: OS disk configuration
- identity: optional identity config (UAMI attach)
EOT

  type = map(object({
    name     = string
    rg_name  = string
    location = string
    size     = string

    nic_keys = list(string)

    admin_username = string
    # Password/SSH keys tum baad me secure source se loge (KV, etc.)

    os_type = string # "linux" or "windows"

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    os_disk = object({
      caching              = string
      storage_account_type = string
      disk_size_gb         = number
    })

    identity = object({
      type         = string       # "SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"
      uami_ids     = list(string) # list of UAMI IDs (from Layer 3 output)
    })
  }))
}

dynamic "identity" {
  for_each = each.value.identity.type != "" ? [each.value.identity] : []
  content {
    type         = identity.value.type
    identity_ids = identity.value.uami_ids
  }
}

variable "acr_m2tfvars" {
  description = <<EOT
Azure Container Registries to create.

Key = logical ACR key.

Each object:
- name: ACR name
- rg_name: target resource group
- location: Azure region
- sku: Basic, Standard, Premium
- admin_enabled: bool (only for dev/test; prod me usually false)
EOT

  type = map(object({
    name          = string
    rg_name       = string
    location      = string
    sku           = string
    admin_enabled = bool
  }))
}

variable "aks_clusters_m2tfvars" {
  description = <<EOT
AKS cluster configurations.

Key = logical AKS key.

Each object:
- name: AKS name
- rg_name: resource group name for AKS
- location: region
- dns_prefix: DNS prefix for AKS
- kubernetes_version: AKS version (or leave empty for default)
- node_resource_group: node RG name (can be auto-generated or explicit)
- default_node_pool: default node pool configuration
- network_profile: basic network settings
- identity: UAMI-based identity configuration
- acr_attach_keys: list of logical ACR keys (from acr_m2tfvars) to attach as ACR pull
- vnet_subnet_key: logical subnet key (from hub_subnets_m2tfvars) for AKS nodes (for Azure CNI)
EOT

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
      mode                = string # "System" or "User"
    })

    network_profile = object({
      network_plugin    = string # "azure" or "kubenet"
      network_policy    = string # "azure", "calico", or ""
      dns_service_ip    = string
      docker_bridge_cidr = string
      service_cidr      = string
    })

    identity = object({
      type     = string       # "SystemAssigned" or "UserAssigned"
      uami_ids = list(string) # if UserAssigned, IDs from UAMI module
    })

    acr_attach_keys = list(string)
    vnet_subnet_key = string
  }))
}

variable "aks_node_pools_m2tfvars" {
  description = <<EOT
Additional AKS node pools.

Key = logical node pool key.

Each object:
- aks_key: logical AKS key (from aks_clusters_m2tfvars)
- name: node pool name
- vm_size, node_count, mode, auto-scaling config, etc.
EOT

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
    mode                = string # "System" or "User"
  }))
}

variable "storage_accounts_m2tfvars" {
  description = <<EOT
Storage accounts to create.

Key = logical storage key.

Each object:
- name: storage account name
- rg_name: resource group name
- location: Azure region
- account_tier: Standard or Premium
- account_replication_type: LRS, GRS, ZRS, etc.
- kind: StorageV2, BlobStorage, FileStorage
- allow_blob_public_access: bool
- enable_https_traffic_only: bool
EOT

  type = map(object({
    name                      = string
    rg_name                   = string
    location                  = string
    account_tier              = string
    account_replication_type  = string
    kind                      = string
    allow_blob_public_access  = bool
    enable_https_traffic_only = bool
  }))
}

variable "key_vaults_m2tfvars" {
  description = <<EOT
Key Vaults to create.

Key = logical KV key.

Each object:
- name
- rg_name
- location
- sku_name: standard or premium
- tenant_id: AAD tenant
- purge_protection_enabled, soft_delete_retention_days
- public_network_access_enabled: bool
EOT

  type = map(object({
    name                        = string
    rg_name                     = string
    location                    = string
    sku_name                    = string
    tenant_id                   = string
    purge_protection_enabled    = bool
    soft_delete_retention_days  = number
    public_network_access_enabled = bool
  }))
}

variable "private_dns_zones_m2tfvars" {
  description = <<EOT
Private DNS zones.

Key = logical DNS zone key.

Each object:
- name: zone name (e.g., privatelink.blob.core.windows.net)
- rg_name: resource group for DNS zone
EOT

  type = map(object({
    name   = string
    rg_name = string
  }))
}

variable "private_dns_zone_links_m2tfvars" {
  description = <<EOT
Virtual Network links for private DNS zones.

Key = logical link key.

Each object:
- name: link name
- dns_zone_key: logical key from private_dns_zones_m2tfvars
- vnet_id: target VNet ID (from hub/spoke)
- registration_enabled: bool
EOT

  type = map(object({
    name                 = string
    dns_zone_key         = string
    vnet_id              = string
    registration_enabled = bool
  }))
}

variable "private_endpoints_m2tfvars" {
  description = <<EOT
Private endpoints for PaaS services.

Key = logical PE key.

Each object:
- name: private endpoint name
- rg_name: RG name
- location: region
- subnet_id: subnet ID where PE will be placed
- target_resource_id: ID of target resource (Storage, KV, etc.)
- subresource_names: list of subresources


variable "app_service_plans_m2tfvars" {
  description = <<EOT
App Service Plans to create.

Key = logical ASP key.

Each object:
- name: ASP name
- rg_name: resource group name
- location: Azure region
- kind: Linux or Windows
- sku: tier + size (e.g., P1v3, Y1, etc.)
- reserved: bool (true for Linux, false for Windows)
EOT

  type = map(object({
    name     = string
    rg_name  = string
    location = string
    kind     = string
    sku_tier = string
    sku_size = string
    reserved = bool
  }))
}

variable "app_services_m2tfvars" {
  description = <<EOT
App Services (Web Apps) configuration.

Key = logical Web App key.

Each object:
- name
- rg_name
- location
- app_service_plan_key: logical key from app_service_plans_m2tfvars
- identity: UAMI/SystemAssigned config
- app_settings: map of app settings
- connection_strings: optional connection strings map
- https_only: bool
EOT

  type = map(object({
    name                  = string
    rg_name               = string
    location              = string
    app_service_plan_key  = string
    https_only            = bool

    identity = object({
      type     = string       # "SystemAssigned", "UserAssigned", or both
      uami_ids = list(string)
    })

    app_settings = map(string)

    connection_strings = optional(map(object({
      name  = string
      type  = string  # SQLAzure, Custom, etc.
      value = string
    })), {})
  }))
}

variable "function_apps_m2tfvars" {
  description = <<EOT
Function Apps configuration.

Key = logical Function key.

Each object:
- name
- rg_name
- location
- app_service_plan_key
- storage_account_id: backing storage account ID
- runtime_stack: dotnet, node, python, etc.
- identity: UAMI/SystemAssigned
- app_settings: map
- https_only: bool
EOT

  type = map(object({
    name                 = string
    rg_name              = string
    location             = string
    app_service_plan_key = string
    storage_account_id   = string
    runtime_stack        = string
    https_only           = bool

    identity = object({
      type     = string
      uami_ids = list(string)
    })

    app_settings = map(string)
  }))
}

variable "logic_apps_m2tfvars" {
  description = <<EOT
Logic Apps (Standard/Workflow) configuration.

Key = logical Logic App key.

Each object:
- name
- rg_name
- location
- kind: "Stateful" or "Stateless" (for Standard)
- identity: identity config
- app_settings: map
EOT

  type = map(object({
    name     = string
    rg_name  = string
    location = string
    kind     = string

    identity = object({
      type     = string
      uami_ids = list(string)
    })

    app_settings = map(string)
  }))
}

variable "app_private_endpoints_m2tfvars" {
  description = <<EOT
Private endpoints for App Service / Function / Logic App.

Key = logical PE key.

Same structure as Layer 6 private_endpoints_m2tfvars:
- name
- rg_name
- location
- subnet_id
- target_resource_id
- subresource_names
- private_dns_zone_keys
EOT

  type = map(object({
    name                 = string
    rg_name              = string
    location             = string
    subnet_id            = string
    target_resource_id   = string
    subresource_names    = list(string)
    private_dns_zone_keys = list(string)
  }))
}

variable "recovery_services_vaults_m2tfvars" {
  description = <<EOT
Recovery Services Vaults configuration.

Key = logical RSV key.

Each object:
- name: vault name
- rg_name: resource group name
- location: Azure region
- sku: Standard, etc.
- soft_delete_enabled: bool
EOT

  type = map(object({
    name                = string
    rg_name             = string
    location            = string
    sku                 = string
    soft_delete_enabled = bool
  }))
}

variable "vm_backup_policies_m2tfvars" {
  description = <<EOT
VM Backup policies.

Key = logical policy key.

Each object:
- name: policy name
- vault_key: logical key from recovery_services_vaults_m2tfvars
- timezone: e.g., "India Standard Time"
- daily_backup_time: "HH:MM"
- daily_retention_days: number
- weekly_retention_weeks: number
- weekly_retention_weekdays: list of weekdays (e.g. ["Sunday"])
- monthly_retention_months: number
- monthly_retention_days_of_month: list(number) or ["Last"]
- yearly_retention_years: number
- yearly_retention_months: list of months (e.g. ["January"])
- yearly_retention_days_of_month: list(number) or ["Last"]
EOT

  type = map(object({
    name                      = string
    vault_key                 = string
    timezone                  = string
    daily_backup_time         = string
    daily_retention_days      = number
    weekly_retention_weeks    = number
    weekly_retention_weekdays = list(string)
    monthly_retention_months  = number
    monthly_retention_days_of_month = list(string)
    yearly_retention_years          = number
    yearly_retention_months         = list(string)
    yearly_retention_days_of_month  = list(string)
  }))
}

variable "vm_backup_protected_items_m2tfvars" {
  description = <<EOT
VMs to be protected by backup.

Key = logical protected VM key.

Each object:
- vault_key: logical key from recovery_services_vaults_m2tfvars
- policy_key: logical key from vm_backup_policies_m2tfvars
- vm_id: ARM ID of the VM
EOT

  type = map(object({
    vault_key  = string
    policy_key = string
    vm_id      = string
  }))
}

variable "log_analytics_workspaces_m2tfvars" {
  description = <<EOT
Log Analytics Workspaces.

Key = logical LAW key.

Each object:
- name
- rg_name
- location
- sku: PerGB2018, etc.
- retention_days: number
EOT

  type = map(object({
    name           = string
    rg_name        = string
    location       = string
    sku            = string
    retention_days = number
  }))
}

variable "application_insights_m2tfvars" {
  description = <<EOT
Application Insights instances.

Key = logical App Insights key.

Each object:
- name
- rg_name
- location
- application_type: web, other
- workspace_key: logical LAW key to link to
EOT

  type = map(object({
    name             = string
    rg_name          = string
    location         = string
    application_type = string
    workspace_key    = string
  }))
}

variable "diagnostic_settings_m2tfvars" {
  description = <<EOT
Diagnostic settings for various resources.

Key = logical diag key.

Each object:
- name
- target_resource_id: resource ID (RG, VNet, Firewall, KV, etc.)
- workspace_key: logical LAW key
- log_categories: list of log categories
- metric_categories: list of metric categories
EOT

  type = map(object({
    name               = string
    target_resource_id = string
    workspace_key      = string
    log_categories     = list(string)
    metric_categories  = list(string)
  }))
}

variable "metric_alerts_m2tfvars" {
  description = <<EOT
Metric alerts configuration.

Key = logical alert key.

Each object:
- name
- resource_id: target resource
- scoping_resource_id: main scoped resource (often same as resource_id)
- description
- severity: 0-4
- frequency: "PT5M" etc.
- window_size: "PT5M", "PT15M", etc.
- enabled: bool
- criteria: metric condition
EOT

  type = map(object({
    name                 = string
    resource_id          = string
    scoping_resource_id  = string
    description          = string
    severity             = number
    frequency            = string
    window_size          = string
    enabled              = bool

    criteria = object({
      metric_namespace = string
      metric_name      = string
      aggregation      = string  # Average, Total, Maximum
      operator         = string  # GreaterThan, LessThan, etc.
      threshold        = number
    })
  }))
}

variable "activity_log_alerts_m2tfvars" {
  description = <<EOT
Activity Log alerts configuration.

Key = logical alert key.

Each object:
- name
- scopes: list of scopes (sub, RG)
- description
- severity: 0-4
- enabled: bool
- operation_name: optional
- category: optional
- resource_group: optional filter
EOT

  type = map(object({
    name        = string
    scopes      = list(string)
    description = string
    severity    = number
    enabled     = bool
    category        = string
    operation_name  = string
    resource_group  = string
  }))
}


variable "automation_accounts_m2tfvars" {
  description = <<EOT
Automation Accounts configuration.

Key = logical AA key.

Each object:
- name: automation account name
- rg_name: resource group name
- location: region
- sku_name: Basic
- identity: identity type + UAMI IDs (optional)
EOT

  type = map(object({
    name     = string
    rg_name  = string
    location = string
    sku_name = string

    identity = object({
      type     = string       # "SystemAssigned", "UserAssigned", or both
      uami_ids = list(string)
    })
  }))
}

variable "subscription_budgets_m2tfvars" {
  description = <<EOT
Subscription-level budgets.

Key = logical budget key.

Each object:
- name: budget name
- subscription_id: target subscription ID
- amount: numeric amount
- time_grain: Monthly, Quarterly, Annually
- start_date: YYYY-MM-DD
- end_date: optional, or empty
- category: Cost
- notifications: map of notification configs
EOT

  type = map(object({
    name           = string
    subscription_id = string
    amount         = number
    time_grain     = string
    start_date     = string
    end_date       = string
    category       = string

    notifications = map(object({
      enabled        = bool
      operator       = string  # EqualTo, GreaterThan
      threshold      = number  # percentage
      contact_emails = list(string)
    }))
  }))
}

variable "extra_policy_assignments_m2tfvars" {
  description = <<EOT
Additional policy assignments (beyond MG-level ones), e.g., subscription or RG-level.

Key = logical policy assignment key.

Each object:
- name: assignment name
- scope: target scope (subscription ID, RG ID)
- policy_definition_id: built-in/custom policy or initiative
- display_name, description
- parameters: map(any)
- enforcement_mode: Default or DoNotEnforce
EOT

  type = map(object({
    name                 = string
    scope                = string
    policy_definition_id = string
    display_name         = string
    description          = string
    parameters           = map(any)
    enforcement_mode     = string
  }))
}