locals {
  # Mandatory tags to be inherited by all RG and resources in this env
  mandatory_tags = {
    environment = var.environment
    owner       = var.owner
    cost_center = var.cost_center
    managed_by  = "terraform"
  }

  # Build a concrete map of Management Groups with resolved parent IDs
  # Step 1: Basic MG info with root as possible parent
  management_groups_resolved = {
    for key, mg in var.management_group_m2tfvars :
    key => {
      display_name = mg.display_name
      # root or "" means attach to tenant root
      parent_id = mg.parent_key == "root" || mg.parent_key == "" ?
        var.root_management_group_id :
        null
    }
  }
}

tags = merge(
  var.mandatory_tags,
  var.extra_tags != null ? var.extra_tags : {}
)

# variable "mandatory_tags" {
#   description = "Mandatory tags inherited from environment."
#   type        = map(string)
# }

# resource "azurerm_resource_group" "this" {
#   # ...
#   tags = var.mandatory_tags
# }

