variable "vault_ids" {
  description = "Map of logical RSV keys to vault IDs."
  type        = map(string)
}

variable "policy_ids" {
  description = "Map of logical policy keys to policy IDs."
  type        = map(string)
}

variable "protected_items" {
  description = "VMs to be protected."

  type = map(object({
    vault_key  = string
    policy_key = string
    vm_id      = string
  }))
}