locals {
  permissions_flattened = {
    for key, role in var.custom_roles :
    key => [
      for p in role.permissions : {
        actions     = p.actions
        not_actions = p.not_actions
      }
    ]
  }
}