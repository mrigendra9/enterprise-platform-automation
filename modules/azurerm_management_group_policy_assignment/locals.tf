locals {
  # Convert logical mg_key to actual mg_id using management_groups_map
  policy_assignments_resolved = {
    for key, pa in var.policy_assignments :
    key => {
      mg_id               = lookup(var.management_groups_map, pa.mg_key, null)
      policy_definition_id = pa.policy_definition_id
      display_name        = pa.display_name
      description         = try(pa.description, null)
      parameters          = try(pa.parameters, {})
      enforcement_mode    = try(pa.enforcement_mode, "Default")
    }
  }
}