variable "management_groups_map" {
  description = "Map of logical management group keys to their IDs, coming from management_group module."
  type        = map(string)
}

variable "policy_assignments" {
  description = <<EOT
Policy assignments to apply at Management Group scope.

Key = logical name (e.g., enforce_tags_platform).

Each object:
- mg_key: logical key used in management_group_m2tfvars
- policy_definition_id: ID of the policy definition (built-in or custom)
- display_name: friendly assignment name
- description: optional
- parameters: optional map of parameters (converted to JSON)
- enforcement_mode: Default or DoNotEnforce
EOT

  type = map(object({
    mg_key               = string
    policy_definition_id = string
    display_name         = string
    description          = optional(string, null)
    parameters           = optional(map(any), {})
    enforcement_mode     = optional(string, "Default")
  }))
}