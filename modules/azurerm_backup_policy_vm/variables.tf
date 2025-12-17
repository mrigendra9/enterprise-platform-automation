variable "vault_ids" {
  description = "Map of logical RSV keys to vault IDs (from recovery_services_vaults module)."
  type        = map(string)
}

variable "policies" {
  description = "VM backup policy configs."
  type = map(object({
    name                      = string
    vault_key                 = string
    timezone                  = string
    daily_backup_time         = string
    daily_retention_days      = number
    weekly_retention_weeks    = number
    weekly_retention_weekdays = list(string)
    monthly_retention_months        = number
    monthly_retention_days_of_month = list(string)
    yearly_retention_years          = number
    yearly_retention_months         = list(string)
    yearly_retention_days_of_month  = list(string)
  }))
}