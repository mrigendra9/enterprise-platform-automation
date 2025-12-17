resource "azurerm_backup_protected_vm" "this" {
  for_each = var.protected_items

  recovery_vault_id = var.vault_ids[each.value.vault_key]
  source_vm_id      = each.value.vm_id
  backup_policy_id  = var.policy_ids[each.value.policy_key]
}