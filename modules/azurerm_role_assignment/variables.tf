variable "role_assignments" {
  description = <<EOT
Role assignments configuration.

Key = logical assignment key.

Each object:
- principal_id: objectId of principal (user, group, SP, UAMI)
- role_definition_id: ID of built-in or custom role
- scope: target assignment scope (sub, RG, resource, MG)
EOT

  type = map(object({
    principal_id       = string
    role_definition_id = string
    scope              = string
  }))
}