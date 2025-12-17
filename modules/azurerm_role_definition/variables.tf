variable "custom_roles" {
  description = <<EOT
Custom role definitions to create.

Key = logical role key.

Each object:
- name: role display name
- description: role description
- scope: base scope for role definition (subscription or MG)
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