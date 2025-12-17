variable "policy_assignments" {
  description = "Extra policy assignments configuration."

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