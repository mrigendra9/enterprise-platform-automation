locals {
  # Build a structure with computed parent IDs
  management_groups_expanded = {
    for key, mg in var.management_groups :
    key => {
      display_name = mg.display_name
      parent_key   = mg.parent_key
      parent_id    = mg.parent_key == "root" || mg.parent_key == "" ?
        var.root_management_group_id :
        null
    }
  }
}