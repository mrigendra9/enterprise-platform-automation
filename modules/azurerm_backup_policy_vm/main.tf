resource "azurerm_backup_policy_vm" "this" {
  for_each = var.policies

  name                = each.value.name
  recovery_vault_name = null
  resource_group_name = null

  recovery_vault_id = var.vault_ids[each.value.vault_key]

  timezone = each.value.timezone

  backup {
    frequency = "Daily"
    time      = each.value.daily_backup_time
  }

  retention_daily {
    count = each.value.daily_retention_days
  }

  retention_weekly {
    count    = each.value.weekly_retention_weeks
    weekdays = each.value.weekly_retention_weekdays
  }

  retention_monthly {
    count    = each.value.monthly_retention_months
    weekdays = null
    days     = each.value.monthly_retention_days_of_month
  }

  retention_yearly {
    count    = each.value.yearly_retention_years
    months   = each.value.yearly_retention_months
    weekdays = null
    days     = each.value.yearly_retention_days_of_month
  }
}